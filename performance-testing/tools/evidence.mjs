import assert from 'node:assert/strict';
import { createHash } from 'node:crypto';
import { readFile, readdir } from 'node:fs/promises';
import { dirname, isAbsolute, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { labels, metric, readSamples, summarizeRuns, validateRun } from '../callback/report.mjs';
import { renderConsole, renderLatencyChart } from './chart.mjs';

export const suiteRoot = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const evidenceRoot = join(suiteRoot, 'evidence');
const json = async name => JSON.parse((await readFile(join(evidenceRoot, name), 'utf8')).replace(/^\uFEFF/, ''));
const digest = bytes => createHash('sha256').update(bytes).digest('hex');

function validateThresholds(summary) {
  for (const entry of Object.values(summary.metrics)) for (const status of Object.values(entry.thresholds ?? {})) {
    assert.equal(typeof status === 'boolean' ? status : status.ok !== true, false, 'Every k6 threshold must pass');
  }
}

export async function loadEvidence() {
  const manifest = await json('manifest.json');
  assert.equal(manifest.schemaVersion, 2);
  const inventory = new Map();
  for (const file of manifest.files) {
    assert.ok(!isAbsolute(file.path) && !file.path.split(/[\\/]/).includes('..'), 'Inventory paths must stay inside evidence/');
    assert.ok(!inventory.has(file.path), `Duplicate inventory entry ${file.path}`);
    const bytes = await readFile(join(evidenceRoot, file.path));
    assert.equal(bytes.length, file.bytes, `Changed size ${file.path}`);
    assert.equal(digest(bytes), file.sha256, `Changed SHA-256 ${file.path}`);
    inventory.set(file.path, file);
  }
  const directory = manifest.callback.directory;
  const derived = new Set(['chart-callback-latency.svg', 'postgres-console.svg', 'redis-console.svg'].map(name => `${directory}/${name}`));
  async function checkInventory(folder, prefix = '') {
    for (const entry of await readdir(folder, { withFileTypes: true })) {
      const path = prefix + entry.name;
      if (entry.isDirectory()) await checkInventory(join(folder, entry.name), path + '/');
      else if (path !== 'manifest.json') assert.ok(inventory.has(path) || derived.has(path), `Unlisted evidence file ${path}`);
    }
  }
  await checkInventory(evidenceRoot);
  const archived = await json(`${directory}/manifest.json`);
  assert.equal(archived.schemaVersion, 2);
  assert.equal(archived.settings.smoke, false);
  assert.equal(archived.conditions.measuredSubmissions, 500);
  assert.equal(archived.conditions.callbacksPerSubmission, 20);
  assert.equal(archived.conditions.concurrentCallbacks, 20);
  assert.equal(archived.conditions.warmupSubmissions, 1);
  assert.equal(archived.conditions.pauseBetweenMeasuredBatchesSeconds, 0);
  assert.equal(archived.conditions.ipQuotaPerMinute, 1000000);
  assert.equal(archived.conditions.rateLimitCheckRetained, true);
  assert.equal(archived.plan.length, 1);
  for (const file of archived.files) {
    assert.deepEqual(inventory.get(`${directory}/${file.path}`), { ...file, path: `${directory}/${file.path}` });
  }
  const retiredSnapshots = archived.removedSourceSnapshots ?? {};
  for (const [name, hash] of Object.entries(retiredSnapshots)) {
    assert.ok(['run.mjs', 'report.mjs', 'evidence.mjs', 'chart.mjs'].includes(name), 'Only retired reporting/tool snapshots may be omitted');
    assert.equal(hash, archived.conditions.sourceHashes[name], 'Retired snapshot must retain its original source hash');
    assert.ok(!archived.files.some(file => file.path === `reproduction/${name}`), 'Retired snapshot must be removed from the inventory');
  }
  for (const [name, hash] of Object.entries(archived.conditions.sourceHashes)) {
    if (Object.hasOwn(retiredSnapshots, name)) continue;
    assert.equal(digest(await readFile(join(evidenceRoot, directory, 'reproduction', name))), hash, `Changed reproduction source ${name}`);
  }
  const results = {};
  for (const variant of ['postgres', 'redis']) {
    const prefix = `${directory}/pair-01/${variant}`;
    const result = await json(`${prefix}/result.json`);
    assert.equal(result.implementation, variant);
    assert.deepEqual(result.conditions, archived.conditions);
    const summary = await json(`${prefix}/measure/k6.json`);
    const samples = await json(`${prefix}/measure/samples.json`);
    const log = await readFile(join(evidenceRoot, prefix, 'measure/k6.txt'), 'utf8');
    assert.deepEqual(samples, readSamples(log, 'measure'), 'Archived samples must match the original console records');
    const verification = await readFile(join(evidenceRoot, prefix, 'measure/verify.txt'), 'utf8');
    const latency = validateRun(summary, verification.match(/= ([\d|]+)\s*$/)?.[1], 500, samples);
    assert.deepEqual(result.latency, latency);
    assert.deepEqual(result, archived.results[variant]);
    const warmup = await json(`${prefix}/warmup/k6.json`);
    validateThresholds(warmup);
    assert.equal(metric(warmup, 'http_reqs').count, 20);
    assert.equal(metric(warmup, 'checks').value, 1);
    assert.equal(metric(warmup, 'http_req_failed').value, 0);
    assert.match(await readFile(join(evidenceRoot, prefix, 'warmup/verify.txt'), 'utf8'), /= 0\|1\|1\s*$/);
    const warmSamples = await json(`${prefix}/warmup/samples.json`);
    assert.deepEqual(warmSamples, readSamples(await readFile(join(evidenceRoot, prefix, 'warmup/k6.txt'), 'utf8'), 'warmup'));
    assert.equal(warmSamples.length, 1);
    assert.equal(warmSamples[0].durationsMs.length, 20);
    const security = await json(`${prefix}/security/k6.json`);
    validateThresholds(security);
    assert.equal(metric(security, 'checks').value, 1);
    assert.equal(metric(security, 'http_req_failed').value, 0);
    assert.match(await readFile(join(evidenceRoot, prefix, 'security/verify.txt'), 'utf8'), /= 0\|0\|0\s*$/);
    for (const name of ['quota-default-tests.xml', 'quota-benchmark-tests.xml']) {
      const xml = await readFile(join(evidenceRoot, directory, 'quota-tests', variant, name), 'utf8');
      const header = xml.match(/<testsuite\b([^>]*)>/)?.[1] ?? '';
      for (const [attribute, expected] of [['tests', '2'], ['errors', '0'], ['failures', '0'], ['skipped', '0']]) {
        assert.equal(header.match(new RegExp(`\\b${attribute}="(\\d+)"`))?.[1], expected, `Quota test report ${name} must pass`);
      }
    }
    assert.equal(await readFile(join(evidenceRoot, directory, `${variant}-console.svg`), 'utf8'), renderConsole(log, labels[variant]));
    results[variant] = result;
  }
  const callback = summarizeRuns(results.postgres, results.redis, archived.plan[0].order);
  assert.deepEqual(callback, await json(`${directory}/summary.json`));
  assert.equal(callback.callbacksPerImplementation, 10000);
  const samples = await Promise.all(['postgres', 'redis'].map(variant => json(`${directory}/pair-01/${variant}/measure/samples.json`)));
  assert.equal(await readFile(join(evidenceRoot, directory, 'chart-callback-latency.svg'), 'utf8'), renderLatencyChart(...samples));
  return { manifest, callback, verifiedFiles: inventory.size };
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const evidence = await loadEvidence();
  console.log(`PASS: SHA-256 and byte counts match all ${evidence.verifiedFiles} archived files.`);
  console.log('PASS: callback p95 recomputed from 10,000 individual durations per implementation; all HTTP/SQL checks pass.');
  console.log('PASS: warm-up exclusion, webhook security, quota tests, comparison conditions and derived images.');
}
