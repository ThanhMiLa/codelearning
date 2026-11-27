import assert from 'node:assert/strict';
import { createHash, randomBytes } from 'node:crypto';
import { createWriteStream } from 'node:fs';
import { cp, mkdir, readFile, readdir, stat, writeFile } from 'node:fs/promises';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { spawn } from 'node:child_process';
import { parseArgs } from 'node:util';
import { compare, metric, readEvents, validateDisjoint, validatePhase } from './report.mjs';

const here = dirname(fileURLToPath(import.meta.url));
const repository = resolve(here, '../..');
const backend = join(repository, 'backend');
const images = {
  maven: 'maven:3.9.6-eclipse-temurin-21-alpine', runtime: 'eclipse-temurin:21-jre-alpine',
  postgres: 'postgres:15-alpine', judgePostgres: 'postgres:16.2', redis: 'redis:7-alpine',
  judgeRedis: 'redis:7.2.4', judge: 'judge0/judge0:1.13.1', k6: 'grafana/k6:2.0.0',
};
const mavenCache = 'codelearning-k6-maven-cache';
let activeChild;
let interrupted = false;
process.on('SIGINT', () => { interrupted = true; activeChild?.kill('SIGTERM'); });
process.on('SIGTERM', () => { interrupted = true; activeChild?.kill('SIGTERM'); });

const hash = value => createHash('sha256').update(value).digest('hex');
const portablePath = value => value.replaceAll('\\', '/');
const pause = milliseconds => new Promise(resolvePause => setTimeout(resolvePause, milliseconds));

function command(program, args, { cwd = here, input, log, allowFailure = false, onLine } = {}) {
  return new Promise((resolveCommand, reject) => {
    const outputFile = log ? createWriteStream(log) : null;
    const child = spawn(program, args, { cwd, shell: false, stdio: ['pipe', 'pipe', 'pipe'] });
    activeChild = child;
    let output = '';
    let pending = '';
    const consume = bytes => {
      const text = bytes.toString();
      outputFile?.write(bytes);
      output += text;
      if (output.length > 1024 * 1024) output = output.slice(-1024 * 1024);
      if (onLine) {
        pending += text;
        const lines = pending.split(/\r?\n/);
        pending = lines.pop();
        for (const line of lines) onLine(line);
      }
    };
    child.stdout.on('data', consume);
    child.stderr.on('data', consume);
    child.on('error', error => { outputFile?.end(); reject(error); });
    child.on('close', code => {
      if (activeChild === child) activeChild = null;
      if (pending && onLine) onLine(pending);
      const finish = () => {
        const result = { code, output };
        if (code !== 0 && !allowFailure) reject(new Error(`${program} exited ${code}${log ? `; see ${log}` : `: ${output.slice(-1500)}`}`));
        else resolveCommand(result);
      };
      if (outputFile) outputFile.end(finish); else finish();
    });
    child.stdin.on('error', () => {});
    child.stdin.end(input);
  });
}

async function ensureImage(image) {
  const existing = await command('docker', ['image', 'inspect', image, '--format', '{{.Id}}'], { allowFailure: true });
  if (existing.code === 0) return existing.output.trim();
  console.log(`Pulling ${image}...`);
  await command('docker', ['pull', image]);
  return (await command('docker', ['image', 'inspect', image, '--format', '{{.Id}}'])).output.trim();
}

async function normalizeAndHash(directory) {
  const digest = createHash('sha256');
  async function visit(folder, prefix = '') {
    for (const entry of (await readdir(folder, { withFileTypes: true })).sort((first, second) => first.name.localeCompare(second.name))) {
      const absolute = join(folder, entry.name);
      const relative = `${prefix}${entry.name}`;
      if (entry.isDirectory()) await visit(absolute, `${relative}/`);
      else if (entry.isFile()) {
        const original = await readFile(absolute);
        const textFile = /\.(java|xml|yaml|yml|properties|config|sql|md|txt)$/.test(entry.name);
        const bytes = textFile ? Buffer.from(original.toString('utf8').replaceAll('\r\n', '\n')) : original;
        if (textFile) await writeFile(absolute, bytes);
        digest.update(relative).update('\0').update(bytes).update('\0');
      }
    }
  }
  await visit(directory);
  return digest.digest('hex');
}

function jsonLine(output) {
  const line = output.split(/\r?\n/).findLast(value => value.trim().startsWith('{'));
  if (!line) throw new Error('Database did not return a JSON verification result');
  return JSON.parse(line);
}

async function main() {
  const { values, positionals } = parseArgs({ allowPositionals: true, options: {
    smoke: { type: 'boolean' }, reverse: { type: 'boolean' }, keep: { type: 'boolean' }, help: { type: 'boolean' },
    submissions: { type: 'string' }, warmup: { type: 'string' }, testcases: { type: 'string' },
    workers: { type: 'string' }, language: { type: 'string' }, 'timeout-seconds': { type: 'string' },
  } });
  if (values.help) {
    console.log('node performance-testing/e2e/run.mjs [OLD|NEW|BOTH] [--smoke] [--reverse] [--submissions 50] [--warmup 3] [--testcases 20] [--workers 20] [--language cpp|python] [--timeout-seconds 60] [--keep]');
    return;
  }
  const variantChoice = positionals[0] ?? 'BOTH';
  assert.ok(['OLD', 'NEW', 'BOTH'].includes(variantChoice) && positionals.length <= 1, 'Choose OLD, NEW or BOTH');
  assert.ok(!values.keep || variantChoice !== 'BOTH', '--keep is only available for a single variant');
  assert.ok(!values.smoke || (!values.submissions && !values.warmup), '--smoke fixes warmup=1 and measured submissions=2');
  const integer = (value, fallback, low, high) => {
    const parsed = value === undefined ? fallback : Number(value);
    assert.ok(Number.isSafeInteger(parsed) && parsed >= low && parsed <= high, `Expected an integer between ${low} and ${high}`);
    return parsed;
  };
  const settings = {
    smoke: values.smoke ?? false,
    submissions: values.smoke ? 2 : integer(values.submissions, 50, 1, 500),
    warmup: values.smoke ? 1 : integer(values.warmup, 3, 1, 20),
    testcases: integer(values.testcases, 20, 1, 100),
    workers: integer(values.workers, 20, 1, 24),
    language: values.language ?? 'cpp',
    timeoutMs: integer(values['timeout-seconds'], 60, 10, 600) * 1000,
  };
  assert.ok(['cpp', 'python'].includes(settings.language), 'Language must be cpp or python');
  settings.intervalMs = settings.testcases * 600 + 1000;
  const order = variantChoice === 'BOTH' ? (values.reverse ? ['NEW', 'OLD'] : ['OLD', 'NEW']) : [variantChoice];
  const runId = `${new Date().toISOString().replace(/[-:.]/g, '').toLowerCase()}-${randomBytes(3).toString('hex')}`;
  const resultRoot = join(here, 'results', `${settings.smoke ? 'smoke-' : ''}${runId}`);
  const snapshot = join(resultRoot, 'backend-source');
  const fixtureDirectory = join(resultRoot, 'fixtures');
  const scriptDirectory = join(resultRoot, 'scripts');
  await mkdir(snapshot, { recursive: true });
  await mkdir(fixtureDirectory);
  await mkdir(scriptDirectory);
  console.log(`Results: ${resultRoot}`);
  console.log(`${settings.smoke ? 'SMOKE CHECK' : 'BENCHMARK'}: ${order.join(' -> ')}, ${settings.submissions} measured + ${settings.warmup} warm-up submissions per variant; ${settings.testcases} testcases; ${settings.workers} Judge0 workers; ${settings.language}`);

  const dockerInfo = JSON.parse((await command('docker', ['info', '--format', '{"os":"{{.OSType}}","architecture":"{{.Architecture}}","cpus":{{.NCPU}},"memoryBytes":{{.MemTotal}},"cgroup":"{{.CgroupVersion}}","version":"{{.ServerVersion}}"}'])).output);
  assert.ok(dockerInfo.os === 'linux' && dockerInfo.cgroup === '1', 'Judge0 1.13.1 requires Linux containers with cgroup v1');
  const imageIds = {};
  for (const [name, image] of Object.entries(images)) imageIds[name] = await ensureImage(image);
  for (const name of ['src', '.mvn', 'pom.xml', 'lombok.config']) {
    try { await cp(join(backend, name), join(snapshot, name), { recursive: true }); }
    catch (error) { if (!['.mvn', 'lombok.config'].includes(name) || error.code !== 'ENOENT') throw error; }
  }
  const backendSourceHash = await normalizeAndHash(snapshot);
  const fixtures = {};
  for (const [name, source] of Object.entries({
    schema: resolve(repository, 'database/schema-only.sql'), indexes: resolve(here, '../callback/fixture-schema.sql'),
    auth: join(here, 'constraints.sql'), seed: join(here, 'seed.sql'), verify: join(here, 'verify.sql'),
  })) {
    fixtures[name] = (await readFile(source, 'utf8')).replaceAll('\r\n', '\n');
    await writeFile(join(fixtureDirectory, `${name}.sql`), fixtures[name]);
  }
  let scriptText = '';
  for (const name of ['e2e.ts', 'protocol.ts']) {
    const text = (await readFile(join(here, name), 'utf8')).replaceAll('\r\n', '\n');
    await writeFile(join(scriptDirectory, name), text);
    scriptText += `${name}\0${text}\0`;
  }
  const patch = (await readFile(resolve(here, '../callback/old.patch'), 'utf8')).replaceAll('\r\n', '\n');
  const patchPath = join(resultRoot, 'old.patch');
  await writeFile(patchPath, patch);
  const composeSource = (await readFile(join(here, 'compose.yml'), 'utf8')).replaceAll('\r\n', '\n');
  const composePath = join(resultRoot, 'compose.yml');
  await writeFile(composePath, composeSource);
  const sourceCode = (await readFile(join(here, 'solutions', `sum.${settings.language === 'cpp' ? 'cpp' : 'py'}`), 'utf8')).replaceAll('\r\n', '\n');
  const conditions = {
    ...settings, sourceHash: hash(sourceCode), backendSourceHash, fixtureHash: hash(JSON.stringify(fixtures)),
    scriptHash: hash(scriptText), runnerHash: hash(await readFile(fileURLToPath(import.meta.url))), composeHash: hash(composeSource),
    judgeImageId: imageIds.judge, k6ImageId: imageIds.k6,
  };
  const gitRevision = (await command('git', ['rev-parse', 'HEAD'], { cwd: repository, allowFailure: true })).output.trim();
  await writeFile(join(resultRoot, 'manifest.json'), JSON.stringify({ conditions, order, dockerInfo, images, imageIds, gitRevision, oldPatchHash: hash(patch) }, null, 2));
  await command('docker', ['volume', 'create', '--label', 'codelearning.purpose=k6-maven-cache', mavenCache]);
  const seedImage = await command('docker', ['image', 'inspect', 'codelearning-backend-build-checks'], { allowFailure: true });
  if (seedImage.code === 0) {
    console.log('Reusing Maven dependencies from the existing backend build image.');
    await command('docker', ['run', '--rm', '--entrypoint', 'sh', '-v', `${mavenCache}:/cache`, 'codelearning-backend-build-checks', '-c', 'cp -an /root/.m2/. /cache/']);
  }

  const credentials = {
    password: randomBytes(24).toString('hex'), database: randomBytes(16).toString('hex'),
    judgeDatabase: randomBytes(16).toString('hex'), judgeRedis: randomBytes(16).toString('hex'),
    jwt: randomBytes(64).toString('hex'), webhook: randomBytes(24).toString('hex'),
  };
  const results = {};
  for (const variant of order) {
    if (interrupted) throw new Error('Benchmark interrupted');
    const folder = join(resultRoot, variant);
    const sourceDirectory = join(folder, 'source');
    const runtimeDirectory = join(folder, 'runtime');
    const configPath = join(folder, 'benchmark.json');
    const appEnvPath = join(folder, 'app.env');
    const judgeConfigPath = join(folder, 'judge0.conf');
    const composeEnvPath = join(folder, 'compose.env');
    const project = `codelearning-e2e-${variant.toLowerCase()}-${runId}`;
    assert.match(project, /^codelearning-e2e-(old|new)-[a-z0-9-]+$/);
    const runtimeImage = `codelearning-e2e-${variant.toLowerCase()}:${runId}`;
    await mkdir(runtimeDirectory, { recursive: true });
    await cp(snapshot, sourceDirectory, { recursive: true });
    await command('git', ['init', '--quiet'], { cwd: sourceDirectory });
    if (variant === 'OLD') {
      await command('git', ['apply', '--check', patchPath], { cwd: sourceDirectory });
      await command('git', ['apply', patchPath], { cwd: sourceDirectory });
      const service = await readFile(join(sourceDirectory, 'src/main/java/com/thanhmila/codelearning/service/oj/OjSubmissionService.java'), 'utf8');
      assert.ok(service.includes('.findByIdWithLock(') && service.includes('counts.processedTestcases()'), 'OLD patch was not applied');
    }
    console.log(`${variant}: building backend copy...`);
    // Compile on Docker's Linux filesystem; writing hundreds of class files over a Windows bind mount is slow.
    const buildContainer = `${project}-build`;
    try {
      await command('docker', ['run', '--rm', '--name', buildContainer, '--label', 'codelearning.purpose=e2e-build', '-v', `${portablePath(sourceDirectory)}:/snapshot:ro`, '-v', `${portablePath(runtimeDirectory)}:/output`, '-v', `${mavenCache}:/root/.m2`, '-w', '/work', '--entrypoint', 'sh', images.maven, '-c', 'cp -a /snapshot/. /work/ && mvn -B -q -Dmaven.test.skip=true package && cp target/codelearning-*.jar /output/app.jar'], { log: join(folder, 'build.log') });
    } finally {
      await command('docker', ['rm', '-f', buildContainer], { allowFailure: true });
    }
    assert.ok((await stat(join(runtimeDirectory, 'app.jar'))).size > 0, 'Expected an executable backend JAR');
    await writeFile(join(runtimeDirectory, 'Dockerfile'), `FROM ${images.runtime}\nWORKDIR /app\nCOPY app.jar app.jar\nENTRYPOINT ["java", "-jar", "app.jar", "--spring.profiles.active=prod"]\n`);
    await command('docker', ['build', '-t', runtimeImage, runtimeDirectory], { log: join(folder, 'image-build.log') });
    const appEnvironment = {
      DB_URL: 'jdbc:postgresql://db:5432/e2e_bench', DB_USERNAME: 'postgres', DB_PASSWORD: credentials.database,
      REDIS_HOST: 'redis', REDIS_PORT: '6379', REDIS_PASSWORD: '',
      RABBITMQ_HOST: '127.0.0.1', RABBITMQ_PORT: '5672', RABBITMQ_USERNAME: 'guest', RABBITMQ_PASSWORD: 'guest',
      SPRING_RABBITMQ_LISTENER_SIMPLE_AUTO_STARTUP: 'false', SPRING_RABBITMQ_LISTENER_DIRECT_AUTO_STARTUP: 'false', SPRING_RABBITMQ_DYNAMIC: 'false',
      SPRING_JPA_HIBERNATE_DDL_AUTO: 'none', JWT_SIGNER_KEY: credentials.jwt,
      JUDGE0_URL: 'http://judge0-server:2358', WEBHOOK_BASE_URL: 'http://backend:8080/codelearning', WEBHOOK_SECRET: credentials.webhook,
      CORS_ALLOWED_ORIGINS: 'http://localhost:3000', WEBSOCKET_ALLOWED_ORIGINS: 'http://localhost:3000', ACCESS_TOKEN_SECURE: 'false', REFRESH_TOKEN_SECURE: 'false',
      CLOUDINARY_CLOUD_NAME: 'benchmark', CLOUDINARY_API_KEY: 'benchmark', CLOUDINARY_API_SECRET: 'benchmark',
      GOOGLE_CLIENT_ID: 'benchmark', PAYOS_CLIENT_ID: 'benchmark', PAYOS_API_KEY: 'benchmark', PAYOS_CHECKSUM_KEY: 'benchmark',
      PAYOS_RETURN_URL: 'http://localhost:3000/payment/success', PAYOS_CANCEL_URL: 'http://localhost:3000/payment/cancel', PAYOS_BASE_URL: 'http://127.0.0.1:9',
      SENDGRID_ENABLED: 'false', SENDGRID_API_KEY: 'benchmark', SENDGRID_WEBHOOK_PUBLIC_KEY: 'benchmark', SENDGRID_FROM_EMAIL: 'benchmark@example.invalid',
      LOGGING_LEVEL_COM_THANHMILA_CODELEARNING: 'WARN',
    };
    await writeFile(appEnvPath, Object.entries(appEnvironment).map(([key, value]) => `${key}=${value}`).join('\n') + '\n');
    await writeFile(judgeConfigPath, Object.entries({
      POSTGRES_HOST: 'judge0-db', POSTGRES_PORT: 5432, POSTGRES_USER: 'judge0', POSTGRES_DB: 'judge0', POSTGRES_PASSWORD: credentials.judgeDatabase,
      REDIS_HOST: 'judge0-redis', REDIS_PORT: 6379, REDIS_PASSWORD: credentials.judgeRedis,
      COUNT: settings.workers, MAX_QUEUE_SIZE: 1000, MAX_SUBMISSION_BATCH_SIZE: 1000,
      CALLBACKS_MAX_TRIES: 3, CALLBACKS_TIMEOUT: 5, JUDGE0_TELEMETRY_ENABLE: 'false',
    }).map(([key, value]) => `${key}=${value}`).join('\n') + '\n');
    const composeVariables = {
      BENCH_DB_PASSWORD: credentials.database, BENCH_BACKEND_IMAGE: runtimeImage,
      BENCH_APP_ENV: portablePath(appEnvPath), BENCH_JUDGE_CONFIG: portablePath(judgeConfigPath), BENCH_K6_CONFIG: portablePath(configPath),
      BENCH_PHASE_RESULTS: portablePath(join(folder, 'warmup')), BENCH_SCRIPTS_DIRECTORY: portablePath(scriptDirectory),
      BENCH_SCHEMA_SQL: portablePath(join(fixtureDirectory, 'schema.sql')), BENCH_INDEXES_SQL: portablePath(join(fixtureDirectory, 'indexes.sql')), BENCH_AUTH_SQL: portablePath(join(fixtureDirectory, 'auth.sql')),
    };
    const writeComposeEnv = () => writeFile(composeEnvPath, Object.entries(composeVariables).map(([key, value]) => `${key}=${JSON.stringify(value)}`).join('\n') + '\n');
    await writeComposeEnv();
    const composeArgs = ['compose', '-f', composePath, '--env-file', composeEnvPath, '-p', project];
    const compose = (args, options) => command('docker', [...composeArgs, ...args], options);
    const db = async (sql, variables = {}) => jsonLine((await compose([
      'exec', '-T', 'db', 'psql', '-X', '-q', '-A', '-t', '-v', 'ON_ERROR_STOP=1', '-U', 'postgres', '-d', 'e2e_bench',
      ...Object.entries(variables).flatMap(([name, value]) => ['-v', `${name}=${value}`]),
    ], { input: sql })).output);
    const redact = output => Object.values(credentials).reduce((text, secret) => text.replaceAll(secret, '[REDACTED]'), output);
    let started = false;
    let valid = false;
    try {
      console.log(`${variant}: starting isolated services (${project})...`);
      // Create bind-mount sources before Compose evaluates every service.
      await writeFile(configPath, '{}');
      await mkdir(join(folder, 'warmup'));
      started = true;
      await compose(['up', '-d', '--wait', '--wait-timeout', '180', 'db', 'redis'], { log: join(folder, 'startup.log') });
      const fixture = await db(fixtures.seed, { password: credentials.password, testcases: settings.testcases });
      await compose(['up', '-d', '--wait', '--wait-timeout', '240', 'backend', 'judge0-workers'], { log: join(folder, 'startup-judge.log') });
      for (const [phase, count] of [['warmup', settings.warmup], ['measure', settings.submissions]]) {
        if (interrupted) throw new Error('Benchmark interrupted');
        const phaseDirectory = join(folder, phase);
        await mkdir(phaseDirectory, { recursive: true });
        composeVariables.BENCH_PHASE_RESULTS = portablePath(phaseDirectory);
        await writeComposeEnv();
        await writeFile(configPath, JSON.stringify({
          baseUrl: 'http://backend:8080/codelearning', origin: 'http://localhost:3000', username: 'e2e_bench', password: credentials.password,
          ...fixture, languageId: settings.language === 'cpp' ? 54 : 71, sourceCode, testcases: settings.testcases,
          iterations: count, intervalMs: settings.intervalMs, timeoutMs: settings.timeoutMs, setupTimeoutMs: 15000, phase,
        }, null, 2));
        console.log(`${variant}: ${phase}, ${count} submissions...`);
        const phaseEvents = [];
        const k6 = await compose(['run', '--rm', '--no-deps', 'k6', 'run', '--quiet', '--log-format', 'raw', '--summary-export', '/results/k6.json', '/scripts/e2e.ts'], {
          log: join(phaseDirectory, 'k6.txt'), allowFailure: true,
          onLine: line => {
            if (!line.startsWith('E2E_RESULT ')) return;
            const event = readEvents(line)[0];
            phaseEvents.push(event);
            console.log(`${variant} ${phase}: ${phaseEvents.length}/${count} ${event.verdict ?? event.error}, ${event.timeToVerdictMs ?? '-'} ms`);
          },
        });
        await writeFile(join(phaseDirectory, 'submissions.json'), JSON.stringify(phaseEvents, null, 2));
        const ids = phaseEvents.map(event => event.submissionId).filter(id => Number.isSafeInteger(id) && id > 0);
        let verification;
        let validationError;
        for (let retry = 0; retry < 10; retry++) {
          verification = await db(fixtures.verify, { submission_ids: JSON.stringify(ids), problem_id: fixture.problemId, user_id: fixture.userId, testcases: settings.testcases });
          try {
            validatePhase(phaseEvents, verification, count, phase === 'warmup' ? count : count + settings.warmup);
            validationError = null;
            break;
          } catch (error) { validationError = error; await pause(200); }
        }
        await writeFile(join(phaseDirectory, 'verify.json'), JSON.stringify(verification, null, 2));
        if (k6.code !== 0) throw new Error(`${variant} ${phase}: k6 exited ${k6.code}; see ${join(phaseDirectory, 'k6.txt')}`);
        if (validationError) throw validationError;
        console.log(`${variant}: ${phase} verified in PostgreSQL (${count}/${count}).`);
      }
      const summary = JSON.parse(await readFile(join(folder, 'measure/k6.json'), 'utf8'));
      const measurement = metric(summary, 'e2e_time_to_verdict');
      const submissionResults = JSON.parse(await readFile(join(folder, 'measure/submissions.json'), 'utf8'));
      const warmupResults = JSON.parse(await readFile(join(folder, 'warmup/submissions.json'), 'utf8'));
      validateDisjoint(warmupResults, submissionResults);
      assert.equal(submissionResults.length, settings.submissions);
      // k6's exit status above enforces every threshold; --summary-export uses a legacy threshold representation.
      results[variant] = {
        variant, valid: true, conditions, project, timeToVerdict: measurement,
        submitResponse: metric(summary, 'submit_response_time'), attempts: metric(summary, 'submission_attempts'),
        completed: metric(summary, 'submission_completed'), failures: metric(summary, 'submission_failures'), timeouts: metric(summary, 'submission_timeouts'),
      };
      await writeFile(join(folder, 'result.json'), JSON.stringify(results[variant], null, 2));
      valid = true;
      console.log(`${variant}: valid ${settings.smoke ? 'smoke check' : 'benchmark'}, p95 time to verdict=${measurement['p(95)'].toFixed(2)} ms.`);
    } catch (error) {
      await writeFile(join(folder, 'result.json'), JSON.stringify({ variant, valid: false, conditions, project, error: error.message }, null, 2));
      throw error;
    } finally {
      if (started) {
        const logs = await compose(['logs', '--no-color', '--tail', '2000'], { allowFailure: true });
        await writeFile(join(folder, 'services.log'), redact(logs.output));
        if (!values.keep) {
          console.log(`${variant}: removing only benchmark project ${project} and its disposable volumes...`);
          await compose(['down', '--volumes', '--remove-orphans', '--timeout', '15'], { log: join(folder, 'cleanup.log'), allowFailure: false });
        } else {
          console.log(`Kept benchmark services for inspection. Cleanup: docker ${composeArgs.join(' ')} down --volumes`);
        }
      }
      if (!valid) console.error(`Invalid run; results retained at ${folder}.`);
    }
  }
  if (results.OLD && results.NEW) {
    const comparison = { ...compare(results.OLD, results.NEW), smoke: settings.smoke, conditions, order };
    await writeFile(join(resultRoot, 'comparison.json'), JSON.stringify(comparison, null, 2));
    const report = [
      `# ${settings.smoke ? 'Smoke check — not a CV benchmark' : 'End-to-end OLD / NEW benchmark'}`, '',
      `Order: ${order.join(' → ')}. Each variant: ${settings.submissions} measured submissions, ${settings.warmup} separate warm-ups, ${settings.testcases} testcases per submission, ${settings.workers} Judge0 workers, language ${settings.language}.`, '',
      '| Metric | OLD | NEW |', '|---|---:|---:|',
      `| p95 time to final verdict | ${comparison.oldP95Ms.toFixed(2)} ms | ${comparison.newP95Ms.toFixed(2)} ms |`,
      `| p95 submit response | ${results.OLD.submitResponse['p(95)'].toFixed(2)} ms | ${results.NEW.submitResponse['p(95)'].toFixed(2)} ms |`,
      `| Completed submissions | ${settings.submissions}/${settings.submissions} | ${settings.submissions}/${settings.submissions} |`,
      '| Failed submissions / timeouts | 0 / 0 | 0 / 0 |', '',
      `Observed p95 reduction: ${comparison.reductionPercent.toFixed(2)}%. Negative values mean NEW was slower in this pair.`, '',
      'One sample is the time from starting POST /online-judge/submissions to receiving the matching final verdict over SockJS/STOMP. Authentication, subscription readiness, warm-up and pacing are outside this metric. All submission verdicts, testcase outputs and problem counters were checked in PostgreSQL.', '',
      settings.smoke ? 'This short run validates the setup. Do not use its latency or percentage as a CV performance claim.' : 'This is one local pair. Repeat pairs with reversed order and report the conditions and variability before using a representative result on a CV.', '',
    ].join('\n');
    await writeFile(join(resultRoot, 'comparison.md'), report);
    console.log(report);
  }
  console.log(`Complete. Results: ${resultRoot}`);
}

main().catch(error => { console.error(error.message); process.exitCode = interrupted ? 130 : 1; });
