import assert from 'node:assert/strict';
import { readFile, writeFile } from 'node:fs/promises';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { labels } from '../callback/report.mjs';

const evidenceRoot = resolve(dirname(fileURLToPath(import.meta.url)), '../evidence');
const escape = value => String(value).replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;');

export function latencyBlocks(samples, windowSize = 100) {
  assert.ok(Number.isSafeInteger(windowSize) && windowSize > 0);
  const values = samples.flatMap(sample => sample.durationsMs);
  assert.ok(values.length > 0 && values.every(value => Number.isFinite(value) && value >= 0));
  const points = [];
  for (let start = 0; start < values.length; start += windowSize) {
    const block = values.slice(start, start + windowSize);
    points.push({
      index: start + (block.length - 1) / 2,
      meanMs: block.reduce((sum, value) => sum + value, 0) / block.length,
      count: block.length,
    });
  }
  return { sampleCount: values.length, points };
}

export function renderLatencyChart(postgresSamples, redisSamples, windowSize = 100) {
  const series = [postgresSamples, redisSamples].map(samples => latencyBlocks(samples, windowSize));
  assert.equal(series[0].sampleCount, series[1].sampleCount);
  assert.ok(series.every(value => value.points.length > 1));
  const count = series[0].sampleCount;
  const width = 1200;
  const height = 490;
  const left = 78;
  const right = 1168;
  const top = 116;
  const bottom = 386;
  const maximum = Math.max(...series.flatMap(value => value.points.map(point => point.meanMs)));
  const step = Math.max(1, 10 ** Math.floor(Math.log10(Math.max(1, maximum))) / 2);
  const axisMaximum = Math.max(step, Math.ceil(maximum / step) * step);
  const x = index => left + index / (count - 1) * (right - left);
  const y = value => bottom - value / axisMaximum * (bottom - top);
  const colors = ['#3478bd', '#cf4e4e'];
  const svg = [
    `<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}" role="img" aria-labelledby="title description">`,
    '<title id="title">Callback latency trend</title>',
    `<desc id="description">Two smooth curves connect non-overlapping ${windowSize}-callback block means. All ${count} measured callbacks per implementation contribute. The curves interpolate between block means for presentation. The implementations ran separately.</desc>`,
    `<rect width="${width}" height="${height}" fill="#ffffff"/>`,
    '<g font-family="Arial, sans-serif" fill="#263344">',
    '<text x="78" y="34" font-size="22" font-weight="700">Callback latency trend</text>',
    `<text x="78" y="59" font-size="14" fill="#59697c">${count.toLocaleString('en-US')} callbacks per implementation · mean of each ${windowSize} consecutive callbacks · ${series[0].points.length} points per curve</text>`,
  ];
  ['postgres', 'redis'].forEach((variant, index) => {
    const legendX = left + index * 280;
    svg.push(`<line x1="${legendX}" y1="87" x2="${legendX + 28}" y2="87" stroke="${colors[index]}" stroke-width="3"/>`);
    svg.push(`<text x="${legendX + 38}" y="92" font-size="14">${labels[variant]}</text>`);
  });
  for (let value = 0; value <= axisMaximum; value += step) {
    const vertical = y(value).toFixed(2);
    svg.push(`<line x1="${left}" y1="${vertical}" x2="${right}" y2="${vertical}" stroke="#e1e6ed"/>`);
    svg.push(`<text x="${left - 14}" y="${Number(vertical) + 5}" text-anchor="end" font-size="13" fill="#59697c">${value}</text>`);
  }
  const tickIndices = [0, ...Array.from({ length: 5 }, (_, index) => Math.round((index + 1) * count / 5) - 1)];
  for (const index of tickIndices) {
    const horizontal = x(index).toFixed(2);
    svg.push(`<line x1="${horizontal}" y1="${bottom}" x2="${horizontal}" y2="${bottom + 7}" stroke="#8995a5"/>`);
    svg.push(`<text x="${horizontal}" y="${bottom + 27}" text-anchor="middle" font-size="13" fill="#59697c">${(index + 1).toLocaleString('en-US')}</text>`);
  }
  series.forEach((value, index) => {
    const points = value.points.map(point => ({ x: x(point.index), y: y(point.meanMs) }));
    const commands = [`M${points[0].x.toFixed(2)},${points[0].y.toFixed(2)}`];
    for (let point = 1; point < points.length; point++) {
      const previous = points[point - 1];
      const current = points[point];
      const middle = ((previous.x + current.x) / 2).toFixed(2);
      // Keep control heights at the endpoints so each curve segment stays within its block means.
      commands.push(`C${middle},${previous.y.toFixed(2)} ${middle},${current.y.toFixed(2)} ${current.x.toFixed(2)},${current.y.toFixed(2)}`);
    }
    svg.push(`<path data-series="${index === 0 ? 'postgres' : 'redis'}" data-sample-count="${count}" data-point-count="${points.length}" data-window-size="${windowSize}" d="${commands.join(' ')}" fill="none" stroke="${colors[index]}" stroke-width="2.5" stroke-linecap="round"/>`);
  });
  svg.push('<text x="23" y="250" transform="rotate(-90 23 250)" text-anchor="middle" font-size="14">Mean callback latency (ms)</text>');
  svg.push('<text x="623" y="443" text-anchor="middle" font-size="14">Callback sample index (submission order, then testcase)</text>');
  svg.push(`<text x="623" y="471" text-anchor="middle" font-size="12" fill="#59697c">Curves connect ${windowSize}-callback means. Separate runs aligned by sample index.</text>`);
  svg.push('</g></svg>\n');
  return svg.join('\n');
}

export function renderConsole(log, label) {
  const lines = log.replace(/\x1b\[[0-9;]*m/g, '').split(/\r?\n/).filter(line => !line.startsWith('CALLBACK_BATCH '));
  while (lines.length && !lines[0].trim()) lines.shift();
  while (lines.length && !lines.at(-1).trim()) lines.pop();
  const width = Math.max(1100, ...lines.map(line => 60 + line.length * 8.5));
  const height = 110 + lines.length * 22;
  return [
    `<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}" role="img" aria-label="${escape(label)} k6 summary rendered from archived log">`,
    `<rect width="${width}" height="${height}" fill="#111923"/>`,
    '<g font-family="monospace" font-size="14" fill="#e3eaf2" xml:space="preserve">',
    `<text x="26" y="32" font-size="18" font-weight="700">${escape(label)}</text>`,
    '<text x="26" y="56" fill="#a4b7ce">Measured-run k6 console output · rendered from archived k6.txt</text>',
    ...lines.map((line, index) => `<text x="26" y="${88 + index * 22}">${escape(line)}</text>`),
    '</g></svg>\n',
  ].join('\n');
}

export async function generateImages() {
  const inventory = JSON.parse(await readFile(join(evidenceRoot, 'manifest.json'), 'utf8'));
  const directory = join(evidenceRoot, inventory.callback.directory);
  const samples = await Promise.all(['postgres', 'redis'].map(async variant => JSON.parse(await readFile(join(directory, `pair-01/${variant}/measure/samples.json`), 'utf8'))));
  await writeFile(join(directory, 'chart-callback-latency.svg'), renderLatencyChart(...samples));
  for (const variant of ['postgres', 'redis']) {
    await writeFile(join(directory, `${variant}-console.svg`), renderConsole(await readFile(join(directory, `pair-01/${variant}/measure/k6.txt`), 'utf8'), labels[variant]));
  }
  console.log(`Generated callback chart and console images from ${inventory.callback.directory}`);
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) await generateImages();
