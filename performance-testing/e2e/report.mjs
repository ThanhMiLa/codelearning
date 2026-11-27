import assert from 'node:assert/strict';

export function readEvents(output) {
  return output.split(/\r?\n/).filter(line => line.startsWith('E2E_RESULT ')).map(line => JSON.parse(line.slice(11)));
}

export function validatePhase(events, database, expectedCount, totalCount) {
  assert.equal(events.length, expectedCount, 'Each submission must produce exactly one result record');
  assert.ok(events.every(event => event.success && !event.timeout && event.verdict === 'ACCEPTED'), 'All submissions must finish Accepted without a timeout');
  assert.ok(events.every(event => Number.isSafeInteger(event.submissionId) && event.submissionId > 0), 'Result IDs must be positive integers');
  assert.equal(new Set(events.map(event => event.submissionId)).size, expectedCount, 'Submission IDs must be distinct');
  assert.ok(events.every(event => Number.isFinite(event.timeToVerdictMs) && event.timeToVerdictMs >= 0), 'Latencies must be finite nonnegative numbers');
  assert.equal(database.requested, expectedCount);
  assert.equal(database.found, expectedCount);
  assert.equal(database.complete, expectedCount, 'Every submission must have all testcase results saved with the correct output');
  assert.equal(database.totalSubmissions, totalCount, 'Security checks must not create extra submissions');
  assert.equal(database.problemSubmissions, totalCount);
  assert.equal(database.problemAccepted, totalCount, 'Each Accepted submission must be counted once');
}

export function metric(summary, name) {
  const entry = summary.metrics?.[name];
  if (!entry) throw new Error(`Missing k6 metric: ${name}`);
  return entry.values ?? entry;
}

export function validateDisjoint(warmup, measured) {
  const allIds = [...warmup, ...measured].map(event => event.submissionId);
  assert.equal(new Set(allIds).size, allIds.length, 'Warm-up and measured submissions must not share IDs');
}

export function compare(oldResult, newResult) {
  assert.equal(oldResult.valid, true, 'OLD run is invalid');
  assert.equal(newResult.valid, true, 'NEW run is invalid');
  for (const key of ['submissions', 'warmup', 'testcases', 'language', 'workers', 'intervalMs', 'timeoutMs', 'sourceHash', 'backendSourceHash', 'fixtureHash', 'scriptHash', 'runnerHash', 'composeHash', 'judgeImageId', 'k6ImageId', 'smoke']) {
    assert.notEqual(oldResult.conditions[key], undefined, `Missing benchmark condition ${key}`);
    assert.equal(oldResult.conditions[key], newResult.conditions[key], `OLD and NEW differ in ${key}`);
  }
  const oldP95 = oldResult.timeToVerdict['p(95)'];
  const newP95 = newResult.timeToVerdict['p(95)'];
  assert.ok(Number.isFinite(oldP95) && oldP95 > 0 && Number.isFinite(newP95) && newP95 > 0, 'Missing valid p95 values');
  return { oldP95Ms: oldP95, newP95Ms: newP95, reductionPercent: (oldP95 - newP95) / oldP95 * 100 };
}
