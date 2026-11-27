import assert from 'node:assert/strict';
import test from 'node:test';
import { compare, metric, readEvents, validateDisjoint, validatePhase } from './report.mjs';

const events = [1, 2].map(submissionId => ({ submissionId, success: true, timeout: false, verdict: 'ACCEPTED', timeToVerdictMs: 500 }));
const database = { requested: 2, found: 2, complete: 2, totalSubmissions: 3, problemSubmissions: 3, problemAccepted: 3 };

test('extracts result records without accepting unrelated log messages', () => {
  assert.deepEqual(readEvents(`noise\nE2E_RESULT ${JSON.stringify(events[0])}\r\n`), [events[0]]);
});

test('rejects missing/duplicate results, timeouts, partial database results and double finalization', () => {
  validatePhase(events, database, 2, 3);
  assert.throws(() => validatePhase(events.slice(1), database, 2, 3));
  assert.throws(() => validatePhase([events[0], events[0]], database, 2, 3));
  assert.throws(() => validatePhase([{ ...events[0], timeout: true }, events[1]], database, 2, 3));
  assert.throws(() => validatePhase(events, { ...database, complete: 1 }, 2, 3));
  assert.throws(() => validatePhase(events, { ...database, problemAccepted: 4 }, 2, 3));
});

test('compares matching valid runs and refuses failed or differently configured runs', () => {
  const conditions = {
    submissions: 2, warmup: 1, testcases: 20, language: 'cpp', workers: 20, intervalMs: 13000, timeoutMs: 60000,
    sourceHash: 'same', backendSourceHash: 'backend', fixtureHash: 'fixture', scriptHash: 'script',
    runnerHash: 'runner', composeHash: 'compose', judgeImageId: 'judge', k6ImageId: 'k6', smoke: true,
  };
  const oldResult = { valid: true, conditions, timeToVerdict: { 'p(95)': 1000 } };
  const newResult = { ...oldResult, timeToVerdict: { 'p(95)': 900 } };
  assert.equal(compare(oldResult, newResult).reductionPercent, 10);
  assert.throws(() => compare(oldResult, { ...newResult, valid: false }));
  assert.throws(() => compare(oldResult, { ...newResult, conditions: { ...conditions, workers: 4 } }));
  assert.throws(() => compare({ ...oldResult, conditions: { workers: 20 } }, newResult));
  assert.throws(() => compare(oldResult, { ...newResult, timeToVerdict: {} }));
});

test('rejects warm-up samples leaking into the measured phase', () => {
  validateDisjoint([{ submissionId: 1 }], [{ submissionId: 2 }, { submissionId: 3 }]);
  assert.throws(() => validateDisjoint([{ submissionId: 1 }], [{ submissionId: 1 }, { submissionId: 3 }]));
});

test('reads both k6 summary-export formats', () => {
  assert.deepEqual(metric({ metrics: { sample: { 'p(95)': 10 } } }, 'sample'), { 'p(95)': 10 });
  assert.deepEqual(metric({ metrics: { sample: { values: { 'p(95)': 10 } } } }, 'sample'), { 'p(95)': 10 });
});
