import assert from 'node:assert/strict';
import { createHash, randomBytes, randomInt } from 'node:crypto';
import { createWriteStream } from 'node:fs';
import { cp, mkdir, readFile, readdir, stat, writeFile } from 'node:fs/promises';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { spawn } from 'node:child_process';
import { parseArgs } from 'node:util';
import { labels, renderReadme, summarizePairs, validateRun } from './report.mjs';
import { metric } from '../e2e/report.mjs';
import { benchmarkQuotaSource } from './quota.mjs';

const here = dirname(fileURLToPath(import.meta.url));
const suite = resolve(here, '..');
const repository = resolve(suite, '..');
const images = { maven: 'maven:3.9.6-eclipse-temurin-21-alpine', runtime: 'eclipse-temurin:21-jre-alpine', postgres: 'postgres:15-alpine', redis: 'redis:7-alpine', k6: 'grafana/k6:2.0.0' };
const cache = 'codelearning-k6-maven-cache';
const portable = value => value.replaceAll('\\', '/');
const sha256 = bytes => createHash('sha256').update(bytes).digest('hex');
const pause = ms => new Promise(resolvePause => setTimeout(resolvePause, ms));
const json = async file => JSON.parse((await readFile(file, 'utf8')).replace(/^\uFEFF/, ''));
const save = (file, value) => writeFile(file, JSON.stringify(value, null, 2) + '\n');
let interrupted = false;
let child;
process.on('SIGINT', () => { interrupted = true; child?.kill('SIGTERM'); });
process.on('SIGTERM', () => { interrupted = true; child?.kill('SIGTERM'); });

function command(program, args, { cwd = here, input, log, allowFailure = false } = {}) {
  return new Promise((resolveCommand, reject) => {
    const stream = log ? createWriteStream(log) : null;
    const process = spawn(program, args, { cwd, shell: false, stdio: ['pipe', 'pipe', 'pipe'] });
    child = process;
    let output = '';
    const receive = bytes => { output += bytes.toString(); if (output.length > 1024 * 1024) output = output.slice(-1024 * 1024); stream?.write(bytes); };
    process.stdout.on('data', receive); process.stderr.on('data', receive);
    process.on('error', error => { stream?.end(); reject(error); });
    process.on('close', code => {
      if (child === process) child = null;
      const finish = () => code !== 0 && !allowFailure ? reject(new Error(`${program} exited ${code}; ${log ?? output.slice(-1200)}`)) : resolveCommand({ code, output });
      if (stream) stream.end(finish); else finish();
    });
    process.stdin.on('error', () => {});
    process.stdin.end(input);
  });
}

async function normalizeTree(folder) {
  const digest = createHash('sha256');
  async function visit(directory, prefix = '') {
    for (const entry of (await readdir(directory, { withFileTypes: true })).sort((a, b) => a.name.localeCompare(b.name))) {
      const relative = prefix + entry.name;
      const file = join(directory, entry.name);
      if (entry.isDirectory()) await visit(file, relative + '/');
      else {
        const original = await readFile(file);
        const textFile = /\.(java|xml|yaml|yml|properties|config|sql|md|txt)$/.test(entry.name);
        const bytes = textFile ? Buffer.from(original.toString('utf8').replaceAll('\r\n', '\n')) : original;
        if (textFile) await writeFile(file, bytes);
        digest.update(relative).update('\0').update(bytes).update('\0');
      }
    }
  }
  await visit(folder);
  return digest.digest('hex');
}

async function initialize(root, settings) {
  const snapshot = join(root, 'backend-source');
  await mkdir(snapshot, { recursive: true });
  const imageIds = {};
  for (const [name, image] of Object.entries(images)) {
    const inspect = await command('docker', ['image', 'inspect', image, '--format', '{{.Id}}'], { allowFailure: true });
    if (inspect.code !== 0) await command('docker', ['pull', image]);
    imageIds[name] = (await command('docker', ['image', 'inspect', image, '--format', '{{.Id}}'])).output.trim();
  }
  for (const name of ['src', '.mvn', 'pom.xml', 'lombok.config']) await cp(join(repository, 'backend', name), join(snapshot, name), { recursive: true });
  const backendSourceHash = await normalizeTree(snapshot);
  const reproduction = join(root, 'reproduction');
  await mkdir(reproduction);
  const sources = { 'schema.sql': join(repository, 'database/schema-only.sql'), 'indexes.sql': join(here, 'fixture-schema.sql'), 'compatibility.sql': join(suite, 'e2e/constraints.sql'), 'seed.sql': join(here, 'seed.sql'), 'verify.sql': join(here, 'verify.sql'), 'postgres-baseline.patch': join(here, 'old.patch'), 'callback.ts': join(here, 'callback.ts'), 'security-probe.ts': join(here, 'security-probe.ts'), 'compose.yml': join(here, 'compose.yml'), 'capture-console.ps1': join(here, 'capture-console.ps1'), 'run.mjs': fileURLToPath(import.meta.url), 'report.mjs': join(here, 'report.mjs'), 'quota.mjs': join(here, 'quota.mjs'), 'RateLimitBenchmarkTest.java': join(here, 'java-tests/RateLimitBenchmarkTest.java') };
  const sourceHashes = {};
  for (const [name, source] of Object.entries(sources)) {
    const text = (await readFile(source, 'utf8')).replaceAll('\r\n', '\n');
    await writeFile(join(reproduction, name), text);
    sourceHashes[name] = sha256(text);
  }
  if (settings.unthrottled) {
    const original = await readFile(join(snapshot, 'src/main/java/com/thanhmila/codelearning/service/auth/RateLimitService.java'), 'utf8');
    const benchmark = benchmarkQuotaSource(original);
    await writeFile(join(reproduction, 'RateLimitService.benchmark.java'), benchmark);
    sourceHashes['RateLimitService.benchmark.java'] = sha256(benchmark);
  }
  const firsts = Array.from({ length: settings.pairs }, (_, index) => index < Math.ceil(settings.pairs / 2) ? 'postgres' : 'redis');
  for (let index = firsts.length - 1; index > 0; index--) {
    const other = randomInt(index + 1); [firsts[index], firsts[other]] = [firsts[other], firsts[index]];
  }
  const plan = firsts.map((first, index) => ({ number: index + 1, order: [first, first === 'postgres' ? 'redis' : 'postgres'] }));
  const dockerInfo = JSON.parse((await command('docker', ['info', '--format', '{"os":"{{.OSType}}","architecture":"{{.Architecture}}","cpus":{{.NCPU}},"memoryBytes":{{.MemTotal}},"cgroup":"{{.CgroupVersion}}","version":"{{.ServerVersion}}"}'])).output);
  assert.equal(dockerInfo.os, 'linux');
  const conditions = { measuredSubmissions: settings.smoke ? (settings.unthrottled ? 6 : 2) : 50, warmupSubmissions: 1, callbacksPerSubmission: 20, vus: 1, concurrentCallbacks: 20, pauseBetweenMeasuredBatchesSeconds: settings.unthrottled ? 0 : 13, warmupReplenishmentSeconds: settings.unthrottled ? 0 : 15, ipQuotaPerMinute: settings.unthrottled ? 1000000 : 100, rateLimitCheckRetained: true, profile: 'prod', backendSourceHash, sourceHashes, imageIds };
  const manifest = { schemaVersion: 1, runId: root.split(/[\\/]/).at(-1), startedAt: new Date().toISOString(), settings, conditions, plan, dockerInfo, images, imageIds, gitRevision: (await command('git', ['rev-parse', 'HEAD'], { cwd: repository })).output.trim(), labels, runtimeImages: {} };
  await save(join(root, 'manifest.json'), manifest);
  await command('docker', ['volume', 'create', '--label', 'codelearning.purpose=k6-maven-cache', cache]);
  const seed = await command('docker', ['image', 'inspect', 'codelearning-backend-build-checks'], { allowFailure: true });
  if (seed.code === 0) await command('docker', ['run', '--rm', '--entrypoint', 'sh', '-v', `${cache}:/cache`, 'codelearning-backend-build-checks', '-c', 'cp -an /root/.m2/. /cache/']);
  for (const variant of ['postgres', 'redis']) {
    console.log(`Building frozen backend: ${labels[variant]}`);
    const folder = join(root, 'build', variant);
    const source = join(folder, 'source');
    const runtime = join(folder, 'runtime');
    await mkdir(runtime, { recursive: true });
    await cp(snapshot, source, { recursive: true });
    if (variant === 'postgres') {
      await command('git', ['init', '--quiet'], { cwd: source });
      await command('git', ['apply', '--check', join(reproduction, 'postgres-baseline.patch')], { cwd: source });
      await command('git', ['apply', join(reproduction, 'postgres-baseline.patch')], { cwd: source });
      const baselineService = await readFile(join(source, 'src/main/java/com/thanhmila/codelearning/service/oj/OjSubmissionService.java'), 'utf8');
      assert.ok(baselineService.includes('.findByIdWithLock(') && baselineService.includes('counts.processedTestcases()'), 'PostgreSQL lock/count baseline patch was not applied');
    }
    const builder = `codelearning-callback-build-${variant}-${manifest.runId}`;
    const buildScript = settings.unthrottled
      ? 'cp -a /snapshot/. /work/ && mkdir -p src/test/java/com/thanhmila/codelearning/benchmark && cp /benchmark/RateLimitBenchmarkTest.java src/test/java/com/thanhmila/codelearning/benchmark/RateLimitBenchmarkTest.java && mvn -B -q -Dtest=RateLimitBenchmarkTest -Dbenchmark.expected-ip-capacity=100 test && cp target/surefire-reports/TEST-com.thanhmila.codelearning.benchmark.RateLimitBenchmarkTest.xml /output/quota-default-tests.xml && cp /benchmark/RateLimitService.benchmark.java src/main/java/com/thanhmila/codelearning/service/auth/RateLimitService.java && mvn -B -q -Dtest=RateLimitBenchmarkTest -Dbenchmark.expected-ip-capacity=1000000 package && cp target/surefire-reports/TEST-com.thanhmila.codelearning.benchmark.RateLimitBenchmarkTest.xml /output/quota-benchmark-tests.xml && cp target/codelearning-*.jar /output/app.jar'
      : 'cp -a /snapshot/. /work/ && mvn -B -q -Dmaven.test.skip=true package && cp target/codelearning-*.jar /output/app.jar';
    try {
      await command('docker', ['run', '--rm', '--name', builder, '--label', 'codelearning.purpose=callback-build', '-v', `${portable(source)}:/snapshot:ro`, '-v', `${portable(runtime)}:/output`, '-v', `${portable(reproduction)}:/benchmark:ro`, '-v', `${cache}:/root/.m2`, '-w', '/work', '--entrypoint', 'sh', images.maven, '-c', buildScript], { log: join(folder, 'build.log') });
    } finally { await command('docker', ['rm', '-f', builder], { allowFailure: true }); }
    assert.ok((await stat(join(runtime, 'app.jar'))).size > 0);
    await writeFile(join(runtime, 'Dockerfile'), `FROM ${images.runtime}\nWORKDIR /app\nCOPY app.jar app.jar\nENTRYPOINT ["java","-jar","app.jar","--spring.profiles.active=prod"]\n`);
    const tag = `codelearning-callback-${variant}:${manifest.runId}`;
    await command('docker', ['build', '-t', tag, runtime], { log: join(folder, 'image.log') });
    manifest.runtimeImages[variant] = { tag, id: (await command('docker', ['image', 'inspect', tag, '--format', '{{.Id}}'])).output.trim() };
    await save(join(root, 'manifest.json'), manifest);
  }
  return manifest;
}

async function runVariant(root, manifest, pair, variant) {
  const folder = join(root, `pair-${String(pair.number).padStart(2, '0')}`, variant);
  const resultFile = join(folder, 'result.json');
  try {
    const result = await json(resultFile);
    if (result.valid) { assert.deepEqual(result.conditions, manifest.conditions); console.log(`Resuming: pair ${pair.number} ${variant} already validated.`); return result; }
  } catch (error) { if (error.code !== 'ENOENT') throw error; }
  await mkdir(folder, { recursive: true });
  const reproduction = join(root, 'reproduction');
  const credentials = { database: randomBytes(18).toString('hex'), webhook: randomBytes(24).toString('hex'), jwt: randomBytes(64).toString('hex') };
  const appEnvironment = {
    DB_URL: 'jdbc:postgresql://db:5432/callback_bench', DB_USERNAME: 'postgres', DB_PASSWORD: credentials.database,
    REDIS_HOST: 'redis', REDIS_PORT: '6379', REDIS_PASSWORD: '',
    RABBITMQ_HOST: '127.0.0.1', RABBITMQ_PORT: '5672', RABBITMQ_USERNAME: 'guest', RABBITMQ_PASSWORD: 'guest',
    SPRING_RABBITMQ_LISTENER_SIMPLE_AUTO_STARTUP: 'false', SPRING_RABBITMQ_LISTENER_DIRECT_AUTO_STARTUP: 'false', SPRING_RABBITMQ_DYNAMIC: 'false',
    SPRING_JPA_HIBERNATE_DDL_AUTO: 'none', JWT_SIGNER_KEY: credentials.jwt,
    JUDGE0_URL: 'http://127.0.0.1:9', WEBHOOK_BASE_URL: 'http://backend:8080/codelearning', WEBHOOK_SECRET: credentials.webhook,
    CORS_ALLOWED_ORIGINS: 'http://localhost:3000', WEBSOCKET_ALLOWED_ORIGINS: 'http://localhost:3000',
    CLOUDINARY_CLOUD_NAME: 'benchmark', CLOUDINARY_API_KEY: 'benchmark', CLOUDINARY_API_SECRET: 'benchmark',
    GOOGLE_CLIENT_ID: 'benchmark', PAYOS_CLIENT_ID: 'benchmark', PAYOS_API_KEY: 'benchmark', PAYOS_CHECKSUM_KEY: 'benchmark', PAYOS_RETURN_URL: 'http://localhost:3000/payment/success', PAYOS_CANCEL_URL: 'http://localhost:3000/payment/cancel', PAYOS_BASE_URL: 'http://127.0.0.1:9',
    SENDGRID_ENABLED: 'false', SENDGRID_API_KEY: 'benchmark', SENDGRID_WEBHOOK_PUBLIC_KEY: 'benchmark', SENDGRID_FROM_EMAIL: 'benchmark@example.invalid', LOGGING_LEVEL_COM_THANHMILA_CODELEARNING: 'WARN',
  };
  const envFile = join(folder, 'compose.env');
  await writeFile(join(folder, 'app.env'), Object.entries(appEnvironment).map(([k, v]) => `${k}=${v}`).join('\n') + '\n');
  await save(join(folder, 'benchmark.json'), { baseUrl: 'http://backend:8080/codelearning', webhookSecret: credentials.webhook });
  const variables = { BENCH_DB_PASSWORD: credentials.database, BENCH_BACKEND_IMAGE: manifest.runtimeImages[variant].tag, BENCH_APP_ENV: portable(join(folder, 'app.env')), BENCH_K6_CONFIG: portable(join(folder, 'benchmark.json')), BENCH_SCHEMA_SQL: portable(join(reproduction, 'schema.sql')), BENCH_INDEXES_SQL: portable(join(reproduction, 'indexes.sql')), BENCH_SCRIPTS_DIRECTORY: portable(reproduction), BENCH_PHASE_RESULTS: portable(join(folder, 'warmup')) };
  const writeEnvironment = () => writeFile(envFile, Object.entries(variables).map(([k, v]) => `${k}=${JSON.stringify(v)}`).join('\n') + '\n');
  await mkdir(join(folder, 'warmup'), { recursive: true });
  await writeEnvironment();
  const project = `codelearning-callback-${manifest.runId}-p${pair.number}-${variant}`;
  assert.match(project, /^codelearning-callback-[a-z0-9-]+-p\d+-(postgres|redis)$/);
  const composeArguments = ['compose', '-f', join(reproduction, 'compose.yml'), '--env-file', envFile, '-p', project];
  const compose = (args, options) => command('docker', [...composeArguments, ...args], options);
  const db = async input => (await compose(['exec', '-T', 'db', 'psql', '-X', '-q', '-A', '-t', '-v', 'ON_ERROR_STOP=1', '-U', 'postgres', '-d', 'callback_bench'], { input })).output.trim();
  let valid = false;
  try {
    console.log(`Pair ${pair.number}/${manifest.settings.pairs}: starting ${labels[variant]}`);
    await save(join(root, 'progress.json'), { pair: pair.number, variant, stage: 'startup', updatedAt: new Date().toISOString() });
    await compose(['up', '-d', '--wait', '--wait-timeout', '180', 'db', 'redis'], { log: join(folder, 'startup.log') });
    await db(await readFile(join(reproduction, 'compatibility.sql'), 'utf8'));
    await db(await readFile(join(reproduction, 'seed.sql'), 'utf8'));
    await compose(['up', '-d', '--wait', '--wait-timeout', '240', 'backend'], { log: join(folder, 'backend-startup.log') });
    if (manifest.settings.unthrottled) {
      const securityFolder = join(folder, 'security');
      await mkdir(securityFolder, { recursive: true });
      variables.BENCH_PHASE_RESULTS = portable(securityFolder);
      await writeEnvironment();
      await compose(['run', '--rm', '--no-deps', 'k6', 'run', '--quiet', '--no-color', '--no-usage-report', '--log-format', 'raw', '--summary-export', '/results/k6.json', '/scripts/security-probe.ts'], { log: join(securityFolder, 'k6.txt') });
      const security = await json(join(securityFolder, 'k6.json'));
      assert.equal(metric(security, 'checks').value, 1);
      assert.equal(metric(security, 'http_req_failed').value, 0);
      const counts = await db(await readFile(join(reproduction, 'verify.sql'), 'utf8'));
      assert.equal(counts, '0|0|0', 'Incorrect callback secret must not mutate any submission');
      await writeFile(join(securityFolder, 'verify.txt'), `measured_complete|warmup_complete|problem_accepted = ${counts}\n`);
      console.log(`Webhook security probe passed: invalid secret rejected; no database mutation.`);
    }
    for (const phase of ['warmup', 'measure']) {
      if (interrupted) throw new Error('Campaign interrupted');
      const phaseFolder = join(folder, phase);
      await mkdir(phaseFolder, { recursive: true });
      variables.BENCH_PHASE_RESULTS = portable(phaseFolder);
      await writeEnvironment();
      const argumentsList = [...composeArguments, 'run', '--rm', '--no-deps', '-e', `PHASE=${phase}`, '-e', `MEASURED_SUBMISSIONS=${manifest.conditions.measuredSubmissions}`, '-e', `PAUSE_SECONDS=${manifest.conditions.pauseBetweenMeasuredBatchesSeconds}`, 'k6', 'run', '--quiet', '--no-color', '--no-usage-report', '--log-format', 'raw', '--summary-export', '/results/k6.json', '/scripts/callback.ts'];
      await save(join(root, 'progress.json'), { pair: pair.number, variant, stage: phase, updatedAt: new Date().toISOString() });
      console.log(`Pair ${pair.number}: ${labels[variant]} ${phase}...`);
      let execution;
      if (phase === 'measure' && manifest.settings.screenshots) {
        const configuration = join(phaseFolder, 'console-command.json');
        await save(configuration, { pair: pair.number, label: labels[variant], arguments: argumentsList, logPath: join(phaseFolder, 'k6.txt'), screenshotPath: join(phaseFolder, 'console.png'), captureMetadataPath: join(phaseFolder, 'capture.json') });
        let lastReported = 0;
        const timer = setInterval(async () => {
          try {
            const text = await readFile(join(phaseFolder, 'k6.txt'), 'utf8');
            const records = [...text.matchAll(/CALLBACK_BATCH (\{[^\r\n]+\})/g)];
            const latest = records.at(-1);
            if (latest) {
              const status = JSON.parse(latest[1]);
              if (status.submission !== lastReported) { lastReported = status.submission; console.log(`Pair ${pair.number} ${variant}: ${status.submission}/${status.expected} batches completed (${status.passed}/20 checks in latest batch).`); }
            }
          } catch { /* The first batch or log file may not exist yet. */ }
        }, 30000);
        try {
          execution = await command('powershell.exe', ['-NoLogo', '-NoProfile', '-File', join(reproduction, 'capture-console.ps1'), '-CommandFile', configuration], { allowFailure: true });
        } finally { clearInterval(timer); }
      } else execution = await command('docker', argumentsList, { log: join(phaseFolder, 'k6.txt'), allowFailure: true });
      assert.equal(execution.code, 0, `k6/capture failed: ${execution.output.slice(-1800)}`);
      const summary = await json(join(phaseFolder, 'k6.json'));
      const counts = await db(await readFile(join(reproduction, 'verify.sql'), 'utf8'));
      await writeFile(join(phaseFolder, 'verify.txt'), `measured_complete|warmup_complete|problem_accepted = ${counts}\n`);
      if (phase === 'warmup') {
        assert.equal(metric(summary, 'http_reqs').count, 20); assert.equal(metric(summary, 'checks').value, 1); assert.equal(metric(summary, 'http_req_failed').value, 0); assert.equal(counts, '0|1|1');
        const seconds = manifest.conditions.warmupReplenishmentSeconds;
        console.log(`Warm-up validated${seconds ? `; replenishing IP limit for ${seconds} seconds` : ''}.`);
        if (seconds) await pause(seconds * 1000);
      } else validateRun(summary, counts, manifest.conditions.measuredSubmissions);
    }
    const latency = metric(await json(join(folder, 'measure/k6.json')), 'http_req_duration');
    const result = { valid: true, pair: pair.number, implementation: variant, label: labels[variant], conditions: manifest.conditions, latency, finishedAt: new Date().toISOString() };
    await save(resultFile, result);
    valid = true;
    console.log(`VALID: pair ${pair.number} ${labels[variant]}, p95=${latency['p(95)'].toFixed(2)} ms; SQL checks passed.`);
    return result;
  } finally {
    if (!valid) {
      const logs = await compose(['logs', '--no-color', '--tail', '400'], { allowFailure: true });
      const redacted = Object.values(credentials).reduce((text, value) => text.replaceAll(value, '[REDACTED]'), logs.output);
      await writeFile(join(folder, 'failure-services.log'), redacted);
      await save(resultFile, { valid: false, pair: pair.number, implementation: variant, conditions: manifest.conditions });
    }
    await compose(['down', '--volumes', '--remove-orphans', '--timeout', '15'], { log: join(folder, 'cleanup.log') });
  }
}

async function publish(root, manifest, summary) {
  const relative = `evidence/callback-campaigns/${manifest.runId}`;
  const destination = join(suite, relative);
  await mkdir(destination, { recursive: true });
  const files = [];
  async function retain(from, to) {
    const bytes = await readFile(join(root, from));
    await mkdir(dirname(join(destination, to)), { recursive: true });
    await writeFile(join(destination, to), bytes);
    files.push({ path: to, bytes: bytes.length, sha256: sha256(bytes) });
  }
  for (const pair of manifest.plan) for (const variant of ['postgres', 'redis']) {
    const folder = `pair-${String(pair.number).padStart(2, '0')}/${variant}`;
    await retain(`${folder}/result.json`, `${folder}/result.json`);
    if (manifest.settings.unthrottled) for (const name of ['k6.json', 'k6.txt', 'verify.txt']) await retain(`${folder}/security/${name}`, `${folder}/security/${name}`);
    for (const phase of ['warmup', 'measure']) {
      for (const name of ['k6.json', 'k6.txt', 'verify.txt']) await retain(`${folder}/${phase}/${name}`, `${folder}/${phase}/${name}`);
      if (phase === 'measure' && manifest.settings.screenshots) for (const name of ['console.png', 'capture.json']) await retain(`${folder}/${phase}/${name}`, `${folder}/${phase}/${name}`);
    }
  }
  if (manifest.settings.unthrottled) for (const variant of ['postgres', 'redis']) for (const name of ['quota-default-tests.xml', 'quota-benchmark-tests.xml']) await retain(`build/${variant}/runtime/${name}`, `quota-tests/${variant}/${name}`);
  for (const name of await readdir(join(root, 'reproduction'))) await retain(`reproduction/${name}`, `reproduction/${name}`);
  await retain('summary.json', 'summary.json');
  await writeFile(join(root, 'BENCHMARK.md'), renderReadme(summary, '.', manifest.conditions));
  await retain('BENCHMARK.md', 'BENCHMARK.md');
  const archiveManifest = { ...manifest, finishedAt: new Date().toISOString(), files };
  await save(join(destination, 'manifest.json'), archiveManifest);
  const globalFile = join(suite, 'evidence/manifest.json');
  const global = await json(globalFile);
  const archivePrefix = `callback-campaigns/${manifest.runId}`;
  for (const file of [...files, { path: 'manifest.json', bytes: (await stat(join(destination, 'manifest.json'))).size, sha256: sha256(await readFile(join(destination, 'manifest.json'))) }]) global.files.push({ ...file, path: `${archivePrefix}/${file.path}` });
  global.callbackCampaigns ??= [];
  global.callbackCampaigns.push({ directory: archivePrefix, pairs: manifest.settings.pairs, screenshots: manifest.settings.screenshots });
  await save(globalFile, global);
  console.log(`Published verified campaign and benchmark report: ${destination}`);
}

async function main() {
  const { values } = parseArgs({ options: { pairs: { type: 'string' }, smoke: { type: 'boolean' }, screenshots: { type: 'boolean' }, unthrottled: { type: 'boolean' }, resume: { type: 'string' }, help: { type: 'boolean' } } });
  if (values.help) { console.log('node performance-testing/callback/run.mjs [--pairs 10] [--screenshots] [--unthrottled] [--smoke] [--resume RUN_ID]'); return; }
  const pairs = values.smoke ? 1 : Number(values.pairs ?? 10);
  assert.ok(Number.isSafeInteger(pairs) && pairs >= 1 && pairs <= 20);
  const screenshots = values.screenshots ?? process.platform === 'win32';
  assert.ok(!screenshots || process.platform === 'win32', 'Live console capture requires Windows');
  const runId = values.resume ?? `${values.smoke ? 'smoke-' : ''}${new Date().toISOString().replace(/[-:.]/g, '').toLowerCase()}-${randomBytes(3).toString('hex')}`;
  assert.match(runId, /^[a-z0-9-]+$/);
  const root = join(here, 'results', runId);
  const manifest = values.resume ? await json(join(root, 'manifest.json')) : await initialize(root, { pairs, screenshots, smoke: values.smoke ?? false, unthrottled: values.unthrottled ?? false });
  console.log(`Campaign: ${root}`);
  console.log(`Plan: ${manifest.plan.map(pair => `${pair.number}:${pair.order.join('→')}`).join(' | ')}`);
  const completed = [];
  for (const pair of manifest.plan) {
    if (interrupted) throw new Error('Campaign interrupted');
    const results = { number: pair.number, order: pair.order };
    for (const variant of pair.order) results[variant] = await runVariant(root, manifest, pair, variant);
    completed.push(results);
    await save(join(root, 'completed-pairs.json'), completed);
    console.log(`PAIR ${pair.number} COMPLETE: ${completed.length}/${manifest.settings.pairs}`);
  }
  const summary = summarizePairs(completed, manifest.settings.pairs);
  await save(join(root, 'summary.json'), summary);
  await save(join(root, 'progress.json'), { completed: true, pairs: completed.length, finishedAt: new Date().toISOString() });
  if (!manifest.settings.smoke && manifest.settings.pairs === 10) await publish(root, manifest, summary);
  else console.log('Setup check complete; results are not published as CV evidence.');
  console.log(JSON.stringify(summary, null, 2));
}

main().catch(error => { console.error(error.stack ?? error.message); process.exitCode = 1; });
