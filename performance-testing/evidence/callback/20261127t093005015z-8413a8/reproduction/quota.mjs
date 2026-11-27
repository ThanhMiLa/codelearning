import assert from 'node:assert/strict';

export function benchmarkQuotaSource(source) {
  const boundary = source.indexOf('// User limit:');
  assert.ok(boundary > 0, 'Cannot identify separate IP and user quota configurations');
  const ip = source.slice(0, boundary);
  assert.equal((ip.match(/capacity\(100\)/g) ?? []).length, 1, 'Expected the production IP capacity of 100');
  assert.equal((ip.match(/refillGreedy\(100,\s*Duration\.ofMinutes\(1\)\)/g) ?? []).length, 1, 'Expected the production IP refill rate of 100/minute');
  return ip.replace('capacity(100)', 'capacity(1_000_000)')
    .replace(/refillGreedy\(100,\s*Duration\.ofMinutes\(1\)\)/, 'refillGreedy(1_000_000, Duration.ofMinutes(1))')
    .replace('// IP limit: 100 requests per 1 minute', '// Benchmark-only IP quota; production sources remain unchanged.') + source.slice(boundary);
}
