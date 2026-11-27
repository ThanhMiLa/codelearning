import assert from 'node:assert/strict';
import { createHash } from 'node:crypto';
import { readFile, readdir } from 'node:fs/promises';
import { dirname, isAbsolute, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { compare, metric, validateDisjoint, validatePhase } from '../e2e/report.mjs';
import { summarizePairs, validateRun } from '../callback/report.mjs';
import { callbackSummaryPath, renderChart } from './chart.mjs';

export const suiteRoot = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const evidenceRoot = join(suiteRoot, 'evidence');
const json = async name => JSON.parse((await readFile(join(evidenceRoot, name), 'utf8')).replace(/^\uFEFF/, ''));
const digest = bytes => createHash('sha256').update(bytes).digest('hex');

function close(actual, expected, description) {
  assert.ok(Number.isFinite(actual) && Number.isFinite(expected) && Math.abs(actual - expected) < 1e-6, description);
}

function quantile(values, probability) {
  const sorted = [...values].sort((first, second) => first - second);
  const position = (sorted.length - 1) * probability;
  const lower = Math.floor(position);
  const upper = Math.ceil(position);
  return sorted[lower] + (sorted[upper] - sorted[lower]) * (position - lower);
}

function validateThresholds(summary) {
  for (const [name, entry] of Object.entries(summary.metrics)) {
    for (const [expression, status] of Object.entries(entry.thresholds ?? {})) {
      // Legacy --summary-export stores "failed": false; handleSummary uses { ok: true }.
      const failed = typeof status === 'boolean' ? status : status.ok !== true;
      assert.equal(failed, false, `Failed threshold: ${name} ${expression}`);
    }
  }
}

export async function loadEvidence() {
  const manifest = await json('manifest.json');
  assert.equal(manifest.schemaVersion, 1);
  const inventory = new Set();
  for (const file of manifest.files) {
    assert.ok(!isAbsolute(file.path) && !file.path.split(/[\\/]/).includes('..'), 'Inventory paths must stay inside evidence/');
    assert.ok(!inventory.has(file.path), `Duplicate inventory entry: ${file.path}`);
    inventory.add(file.path);
    const bytes = await readFile(join(evidenceRoot, file.path));
    assert.equal(bytes.length, file.bytes, `Changed size: ${file.path}`);
    assert.equal(digest(bytes), file.sha256, `Changed SHA-256: ${file.path}`);
  }
  async function checkInventory(folder, prefix = '') {
    for (const entry of await readdir(folder, { withFileTypes: true })) {
      const relative = `${prefix}${entry.name}`;
      if (entry.isDirectory()) await checkInventory(join(folder, entry.name), `${relative}/`);
      else if (relative !== 'manifest.json' && relative !== 'chart-callback-p95.svg') assert.ok(inventory.has(relative), `Unlisted evidence file: ${relative}`);
    }
  }
  await checkInventory(evidenceRoot);
  const chart = await readFile(join(evidenceRoot, 'chart-callback-p95.svg'), 'utf8');
  assert.equal(chart, renderChart(await json(callbackSummaryPath)), 'Chart must match its archived source data');

  const callback = [];
  for (const pair of manifest.callback.pairs) {
    const summaries = {};
    for (const variant of ['OLD', 'NEW']) {
      const folder = `callback/${pair.id}/${variant}`;
      const summary = await json(`${folder}/k6.json`);
      validateThresholds(summary);
      assert.equal(metric(summary, 'http_reqs').count, manifest.callback.measuredCallbacks);
      assert.equal(metric(summary, 'iterations').count, manifest.callback.submissions);
      assert.equal(metric(summary, 'checks').value, 1);
      assert.equal(metric(summary, 'checks').fails, 0);
      assert.equal(metric(summary, 'http_req_failed').value, 0);
      const verification = await readFile(join(evidenceRoot, folder, 'verify.txt'), 'utf8');
      assert.match(verification, /measured_complete\|warmup_complete\|problem_accepted = 50\|1\|51\s*$/);
      summaries[variant] = metric(summary, 'http_req_duration');
    }
    const oldP95 = summaries.OLD['p(95)'];
    const newP95 = summaries.NEW['p(95)'];
    assert.ok(oldP95 > 0 && newP95 > 0);
    callback.push({ ...pair, ...summaries, reductionPercent: (oldP95 - newP95) / oldP95 * 100 });
  }

  const folder = manifest.e2e.directory;
  const originalManifest = await json(`${folder}/manifest.json`);
  assert.equal(originalManifest.conditions.smoke, false);
  const runs = {};
  for (const variant of ['OLD', 'NEW']) {
    const result = await json(`${folder}/${variant}/result.json`);
    assert.deepEqual(result.conditions, originalManifest.conditions);
    const { submissions, warmup } = result.conditions;
    const warmEvents = await json(`${folder}/${variant}/warmup/submissions.json`);
    const warmDatabase = await json(`${folder}/${variant}/warmup/verify.json`);
    const events = await json(`${folder}/${variant}/measure/submissions.json`);
    const database = await json(`${folder}/${variant}/measure/verify.json`);
    validatePhase(warmEvents, warmDatabase, warmup, warmup);
    validatePhase(events, database, submissions, submissions + warmup);
    validateDisjoint(warmEvents, events);
    for (const phase of ['warmup', 'measure']) {
      const summary = await json(`${folder}/${variant}/${phase}/k6.json`);
      const expected = phase === 'warmup' ? warmup : submissions;
      validateThresholds(summary);
      for (const name of ['submission_attempts', 'submission_completed', 'e2e_time_to_verdict']) {
        assert.equal(metric(summary, name).count, expected);
      }
      for (const name of ['submission_failures', 'submission_timeouts']) assert.equal(metric(summary, name).count, 0);
      assert.equal(metric(summary, 'submission_success').value, 1);
      assert.equal(metric(summary, 'http_req_failed').value, 0);
      assert.equal(metric(summary, 'checks').fails, 0);
      if (phase === 'measure') {
        close(result.submitResponse['p(95)'], metric(summary, 'submit_response_time')['p(95)'], 'POST p95 must match k6');
      }
    }
    const values = events.map(event => event.timeToVerdictMs);
    for (const [name, probability] of [['med', 0.5], ['p(90)', 0.9], ['p(95)', 0.95]]) {
      close(result.timeToVerdict[name], quantile(values, probability), `${variant} ${name} must match individual samples`);
    }
    close(result.timeToVerdict.avg, values.reduce((sum, value) => sum + value, 0) / values.length, `${variant} average must match samples`);
    assert.equal(result.timeToVerdict.count, values.length);
    assert.equal(result.timeToVerdict.min, Math.min(...values));
    assert.equal(result.timeToVerdict.max, Math.max(...values));
    assert.equal(result.attempts.count, submissions);
    assert.equal(result.completed.count, submissions);
    assert.equal(result.failures.count, 0);
    assert.equal(result.timeouts.count, 0);
    runs[variant] = { ...result, events, database };
  }
  const comparison = compare(runs.OLD, runs.NEW);
  const recordedComparison = await json(`${folder}/comparison.json`);
  for (const key of ['oldP95Ms', 'newP95Ms', 'reductionPercent']) {
    close(comparison[key], recordedComparison[key], `Comparison ${key} must match preserved export`);
  }
  assert.deepEqual(recordedComparison.conditions, originalManifest.conditions);
  assert.deepEqual(recordedComparison.order, originalManifest.order);
  const campaigns = [];
  for (const campaign of manifest.callbackCampaigns ?? []) {
    const archived = await json(`${campaign.directory}/manifest.json`);
    assert.equal(archived.settings.smoke, false);
    const pairs = [];
    for (const planned of archived.plan) {
      const pair = { number: planned.number, order: planned.order };
      for (const variant of ['postgres', 'redis']) {
        const folder = `${campaign.directory}/pair-${String(planned.number).padStart(2, '0')}/${variant}`;
        const result = await json(`${folder}/result.json`);
        assert.deepEqual(result.conditions, archived.conditions);
        const summary = await json(`${folder}/measure/k6.json`);
        const verification = await readFile(join(evidenceRoot, folder, 'measure/verify.txt'), 'utf8');
        const counts = verification.match(/= ([\d|]+)\s*$/)?.[1];
        const latency = validateRun(summary, counts, archived.conditions.measuredSubmissions);
        assert.deepEqual(result.latency, latency);
        if (archived.settings.unthrottled) {
          assert.equal(archived.conditions.ipQuotaPerMinute, 1000000);
          assert.equal(archived.conditions.pauseBetweenMeasuredBatchesSeconds, 0);
          const security = await json(`${folder}/security/k6.json`);
          assert.equal(metric(security, 'checks').value, 1);
          assert.equal(metric(security, 'http_req_failed').value, 0);
          assert.match(await readFile(join(evidenceRoot, folder, 'security/verify.txt'), 'utf8'), /= 0\|0\|0\s*$/);
        }
        const warmup = await json(`${folder}/warmup/k6.json`);
        assert.equal(metric(warmup, 'http_reqs').count, 20);
        assert.equal(metric(warmup, 'checks').value, 1);
        assert.equal(metric(warmup, 'http_req_failed').value, 0);
        assert.match(await readFile(join(evidenceRoot, folder, 'warmup/verify.txt'), 'utf8'), /= 0\|1\|1\s*$/);
        if (archived.settings.screenshots) {
          const capture = await json(`${folder}/measure/capture.json`);
          assert.equal(capture.capture, 'live-console-after-command-exit');
          assert.equal(capture.code, 0);
          assert.ok(Date.parse(capture.capturedAt) >= Date.parse(capture.finishedAt));
          const image = await readFile(join(evidenceRoot, folder, 'measure/console.png'));
          assert.equal(image.subarray(0, 8).toString('hex'), '89504e470d0a1a0a');
        }
        pair[variant] = result;
      }
      pairs.push(pair);
    }
    if (archived.settings.unthrottled) for (const variant of ['postgres', 'redis']) for (const name of ['quota-default-tests.xml', 'quota-benchmark-tests.xml']) {
      const xml = await readFile(join(evidenceRoot, campaign.directory, 'quota-tests', variant, name), 'utf8');
      const header = xml.match(/<testsuite\b([^>]*)>/)?.[1] ?? '';
      for (const [attribute, expected] of [['tests', '2'], ['errors', '0'], ['failures', '0'], ['skipped', '0']]) {
        assert.equal(header.match(new RegExp(`\\b${attribute}="(\\d+)"`))?.[1], expected, `Quota test report ${name} must pass`);
      }
    }
    const summary = summarizePairs(pairs, archived.settings.pairs);
    assert.deepEqual(summary, await json(`${campaign.directory}/summary.json`));
    assert.equal(summary.postgresFirstPairs, 5);
    assert.equal(summary.redisFirstPairs, 5);
    campaigns.push({ directory: campaign.directory, summary });
  }
  return { manifest, callback, campaigns, e2e: { ...runs, comparison, manifest: originalManifest }, verifiedFiles: inventory.size };
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const evidence = await loadEvidence();
  console.log(`PASS: SHA-256 and byte counts match all ${evidence.verifiedFiles} archived files.`);
  console.log('PASS: derived callback chart matches the archived summary.');
  for (const pair of evidence.callback) {
    console.log(`PASS: callback ${pair.id}: 1000/1000 checks and 50|1|51 SQL verification per variant; p95 reduction ${pair.reductionPercent.toFixed(2)}%.`);
  }
  console.log(`PASS: E2E: 50 measured + 3 warm-up submissions per variant, all Accepted; matching conditions; no failures/timeouts.`);
  console.log(`PASS: E2E percentiles recomputed from individual samples; p95 reduction ${evidence.e2e.comparison.reductionPercent.toFixed(2)}%.`);
  for (const campaign of evidence.campaigns) {
    console.log(`PASS: ${campaign.summary.pairCount}-pair callback campaign: ${campaign.summary.totalMeasuredCallbacksPerImplementation} measured callbacks per implementation, all k6/SQL checks passed; median paired p95 reduction ${campaign.summary.medianPairedP95ReductionPercent.toFixed(2)}%.`);
  }
}
