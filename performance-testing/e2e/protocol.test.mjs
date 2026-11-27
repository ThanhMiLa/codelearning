import assert from 'node:assert/strict';
import test from 'node:test';
import { decodeSockJs, encodeFrame, StompDecoder, utf8Length, VerdictTracker } from './protocol.ts';

test('SockJS open, heartbeat, batched messages and close', () => {
  assert.deepEqual(decodeSockJs('o'), { opened: true, messages: [] });
  assert.deepEqual(decodeSockJs('h'), { opened: false, messages: [] });
  assert.deepEqual(decodeSockJs('a["first","second"]'), { opened: false, messages: ['first', 'second'] });
  assert.throws(() => decodeSockJs('c[3000,"closed"]'), /closed/);
  assert.throws(() => decodeSockJs('a[123]'), /array of strings/);
});

test('fragmented STOMP frames, heartbeats and multiple frames per packet', () => {
  const decoder = new StompDecoder();
  const first = encodeFrame('MESSAGE', { destination: '/topic/1' }, '{"submissionId":4}');
  const second = encodeFrame('CONNECTED', { version: '1.2' });
  assert.deepEqual(decoder.push('\n' + first.slice(0, 21)), []);
  const frames = decoder.push(first.slice(21) + '\n' + second);
  assert.equal(frames.length, 2);
  assert.equal(frames[0].body, '{"submissionId":4}');
  assert.equal(frames[1].command, 'CONNECTED');
});

test('content-length counts UTF-8 bytes and permits NUL within the body', () => {
  const body = 'Kết quả 🧪\0\r\n42';
  assert.equal(utf8Length(body), Buffer.byteLength(body));
  const packet = encodeFrame('MESSAGE', { destination: '/topic/1' }, body);
  const decoder = new StompDecoder();
  assert.deepEqual(decoder.push(packet.slice(0, -1)), []);
  assert.equal(decoder.push('\0')[0].body, body);
});

test('CRLF headers, escaped headers, first repeated header and malformed lengths', () => {
  const decoder = new StompDecoder();
  const frames = decoder.push('MESSAGE\r\nx:first\\cvalue\r\nx:ignored\r\ncontent-length:2\r\n\r\n42\0');
  assert.equal(frames[0].headers.x, 'first:value');
  assert.equal(frames[0].body, '42');
  assert.throws(() => new StompDecoder().push('MESSAGE\ncontent-length:1\n\n42\0'), /content-length/);
  const header = { destination: '/topic/colon:line\nbackslash\\' };
  assert.equal(new StompDecoder().push(encodeFrame('SEND', header, '42'))[0].headers.destination, header.destination);
});

const final = (id, verdict = 'ACCEPTED') => ({
  submissionId: id, overallVerdict: verdict, processedTestcases: 20, totalTestcases: 20,
});

test('correlates the final event by submission ID and ignores pending or unrelated results', () => {
  const tracker = new VerdictTracker();
  tracker.identify(7);
  assert.equal(tracker.observe(final(8), 100), null);
  assert.equal(tracker.observe(final(7, 'PENDING'), 120), null);
  assert.equal(tracker.observe(final(7, 'PROCESSING'), 130), null);
  assert.equal(tracker.observe(final(7), 140).receivedAt, 140);
  assert.equal(tracker.observe(final(7), 150), null);
});

test('uses actual WebSocket receipt time when verdict precedes the POST response', () => {
  const tracker = new VerdictTracker();
  tracker.observe(final(9), 90);
  tracker.observe(final(7), 120);
  tracker.observe(final(7), 130);
  const result = tracker.identify(7);
  assert.equal(result.receivedAt, 120);
  assert.equal(result.submissionId, 7);
});
