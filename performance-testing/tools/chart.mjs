import assert from 'node:assert/strict';
import { readFile, writeFile } from 'node:fs/promises';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { quantile } from '../callback/report.mjs';

export const callbackSummaryPath = 'callback-campaigns/20261127t044255158z-195690/summary.json';
const evidenceRoot = resolve(dirname(fileURLToPath(import.meta.url)), '../evidence');

export function renderChart(summary) {
  const pairs = summary.pairs;
  assert.equal(pairs.length, summary.pairCount);
  const postgres = pairs.map(pair => pair.postgresP95Ms);
  const redis = pairs.map(pair => pair.redisP95Ms);
  assert.ok([...postgres, ...redis].every(value => Number.isFinite(value) && value > 0));
  const medians = [quantile(postgres, 0.5), quantile(redis, 0.5)];
  const maximum = Math.ceil(Math.max(...postgres, ...redis) / 50) * 50;
  const left = 76;
  const top = 70;
  const bottom = 302;
  const plotWidth = 760;
  const groupWidth = plotWidth / pairs.length;
  const barWidth = groupWidth * 0.29;
  const y = value => bottom - value / maximum * (bottom - top);
  const svg = [
    '<svg xmlns="http://www.w3.org/2000/svg" width="1080" height="360" viewBox="0 0 1080 360" role="img" aria-labelledby="title description">',
    '<title id="title">Judge-callback p95 latency by comparison pair</title>',
    '<desc id="description">Each pair shows PostgreSQL row locks on the left and Redis atomic counters on the right. Dashed lines mark medians of the ten run-level p95 values: PostgreSQL ' + medians[0].toFixed(2) + ' ms and Redis ' + medians[1].toFixed(2) + ' ms.</desc>',
    '<rect width="1080" height="360" fill="#ffffff"/>',
    '<defs><pattern id="redis-pattern" width="6" height="6" patternUnits="userSpaceOnUse"><rect width="6" height="6" fill="#b45309"/><path d="M-1 1 L1 -1 M0 6 L6 0 M5 7 L7 5" stroke="#ffffff" stroke-width="1"/></pattern></defs>',
    '<g font-family="Arial, sans-serif" font-size="12" fill="#172033">',
    '<text x="76" y="25" font-size="18" font-weight="700">Judge-callback p95 by comparison pair</text>',
    '<rect x="76" y="42" width="16" height="12" fill="#2556a8"/><text x="100" y="53">PostgreSQL row locks · left bar</text>',
    '<rect x="370" y="42" width="16" height="12" fill="url(#redis-pattern)"/><text x="394" y="53">Redis atomic counters · right bar</text>',
  ];
  for (let value = 0; value <= maximum; value += 50) {
    svg.push('<line x1="' + left + '" y1="' + y(value) + '" x2="' + (left + plotWidth) + '" y2="' + y(value) + '" stroke="#dde2e8"/>');
    svg.push('<text x="65" y="' + (y(value) + 4) + '" text-anchor="end">' + value + '</text>');
  }
  pairs.forEach((pair, index) => {
    const center = left + groupWidth * (index + 0.5);
    for (const [offset, value, fill, label] of [
      [-barWidth - 2, postgres[index], '#2556a8', 'PostgreSQL'],
      [2, redis[index], 'url(#redis-pattern)', 'Redis'],
    ]) {
      svg.push('<rect x="' + (center + offset) + '" y="' + y(value) + '" width="' + barWidth + '" height="' + (bottom - y(value)) + '" fill="' + fill + '"><title>Pair ' + pair.number + ', ' + label + ': ' + value.toFixed(2) + ' ms</title></rect>');
    }
    svg.push('<text x="' + center + '" y="323" text-anchor="middle">' + pair.number + '</text>');
  });
  for (const [index, label, color] of [[0, 'PostgreSQL', '#2556a8'], [1, 'Redis', '#b45309']]) {
    const height = y(medians[index]);
    svg.push('<line x1="' + left + '" y1="' + height + '" x2="847" y2="' + height + '" stroke="' + color + '" stroke-width="2" stroke-dasharray="7 4"/>');
    svg.push('<text x="857" y="' + (height + 4) + '" font-weight="700">' + label + ' median ' + medians[index].toFixed(2) + ' ms</text>');
  }
  svg.push('<text x="456" y="348" text-anchor="middle">Comparison pair</text>');
  svg.push('<text x="20" y="185" transform="rotate(-90 20 185)" text-anchor="middle">p95 latency (ms)</text>');
  svg.push('</g></svg>\n');
  return svg.join('\n');
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const summary = JSON.parse(await readFile(join(evidenceRoot, callbackSummaryPath), 'utf8'));
  await writeFile(join(evidenceRoot, 'chart-callback-p95.svg'), renderChart(summary));
  console.log('Generated evidence/chart-callback-p95.svg from archived callback summary.');
}
