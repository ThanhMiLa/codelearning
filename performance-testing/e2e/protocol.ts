export interface StompFrame {
  command: string;
  headers: Record<string, string>;
  body: string;
}

export function utf8Length(value: string): number {
  let length = 0;
  for (const character of value) {
    const code = character.codePointAt(0)!;
    length += code <= 0x7f ? 1 : code <= 0x7ff ? 2 : code <= 0xffff ? 3 : 4;
  }
  return length;
}

function escapeHeader(value: string): string {
  return value.replace(/\\/g, '\\\\').replace(/\r/g, '\\r').replace(/\n/g, '\\n').replace(/:/g, '\\c');
}

function unescapeHeader(value: string): string {
  let decoded = '';
  const escapes: Record<string, string> = { '\\': '\\', r: '\r', n: '\n', c: ':' };
  for (let index = 0; index < value.length; index++) {
    if (value[index] !== '\\') {
      decoded += value[index];
    } else {
      const escaped = value[++index];
      if (!(escaped in escapes)) throw new Error('Invalid STOMP header escape');
      decoded += escapes[escaped];
    }
  }
  return decoded;
}

export function encodeFrame(command: string, headers: Record<string, string>, body = ''): string {
  const rawHeaders = command === 'CONNECT' || command === 'CONNECTED';
  const lines = Object.entries(headers).map(([key, value]) => `${key}:${rawHeaders ? value : escapeHeader(value)}`);
  if (body.length > 0) lines.push(`content-length:${utf8Length(body)}`);
  return `${command}\n${lines.join('\n')}\n\n${body}\0`;
}

export function decodeSockJs(packet: string): { opened: boolean; messages: string[] } {
  if (packet === 'o') return { opened: true, messages: [] };
  if (packet === 'h') return { opened: false, messages: [] };
  if (packet.startsWith('c')) throw new Error(`SockJS closed: ${packet.slice(1)}`);
  if (!packet.startsWith('a')) throw new Error('Unexpected SockJS frame');
  const messages: unknown = JSON.parse(packet.slice(1));
  if (!Array.isArray(messages) || !messages.every(value => typeof value === 'string')) {
    throw new Error('SockJS payload must be an array of strings');
  }
  return { opened: false, messages };
}

export class StompDecoder {
  private buffer = '';

  push(chunk: string): StompFrame[] {
    this.buffer += chunk;
    if (this.buffer.length > 2 * 1024 * 1024) throw new Error('STOMP frame exceeds benchmark limit');
    const frames: StompFrame[] = [];
    while (true) {
      this.buffer = this.buffer.replace(/^(?:\r?\n)+/, '');
      const separator = /\r?\n\r?\n/.exec(this.buffer);
      if (!separator) break;
      const lines = this.buffer.slice(0, separator.index).split(/\r?\n/);
      const command = lines.shift()!;
      const headers: Record<string, string> = {};
      for (const line of lines) {
        const colon = line.indexOf(':');
        if (colon < 1) throw new Error('Malformed STOMP header');
        const raw = command === 'CONNECT' || command === 'CONNECTED';
        const key = raw ? line.slice(0, colon) : unescapeHeader(line.slice(0, colon));
        if (!(key in headers)) headers[key] = raw ? line.slice(colon + 1) : unescapeHeader(line.slice(colon + 1));
      }
      const bodyStart = separator.index + separator[0].length;
      let bodyEnd = this.buffer.indexOf('\0', bodyStart);
      if (headers['content-length'] !== undefined) {
        if (!/^\d+$/.test(headers['content-length'])) throw new Error('Invalid STOMP content-length');
        const expectedBytes = Number(headers['content-length']);
        if (!Number.isSafeInteger(expectedBytes) || expectedBytes > 2 * 1024 * 1024) throw new Error('Invalid STOMP body size');
        let bytes = 0;
        bodyEnd = bodyStart;
        for (const character of this.buffer.slice(bodyStart)) {
          if (bytes >= expectedBytes) break;
          bytes += utf8Length(character);
          bodyEnd += character.length;
        }
        if (bytes < expectedBytes || bodyEnd === this.buffer.length) break;
        if (bytes !== expectedBytes || this.buffer[bodyEnd] !== '\0') throw new Error('STOMP content-length does not match its body');
      } else if (bodyEnd < 0) {
        break;
      }
      frames.push({ command, headers, body: this.buffer.slice(bodyStart, bodyEnd) });
      this.buffer = this.buffer.slice(bodyEnd + 1);
    }
    return frames;
  }
}

export interface VerdictMessage {
  submissionId: number;
  overallVerdict: string;
  processedTestcases: number;
  totalTestcases: number;
}

export interface FinalVerdict extends VerdictMessage {
  receivedAt: number;
}

const terminalVerdicts = new Set([
  'ACCEPTED', 'WRONG_ANSWER', 'TIME_LIMIT_EXCEEDED', 'COMPILATION_ERROR',
  'RUNTIME_ERROR', 'MEMORY_LIMIT_EXCEEDED', 'INTERNAL_ERROR',
]);

/** Retains receipt timestamps when the final event arrives before the POST response. */
export class VerdictTracker {
  private submissionId: number | null = null;
  private earlyResults = new Map<number, FinalVerdict>();
  private finalResult: FinalVerdict | null = null;

  identify(submissionId: number): FinalVerdict | null {
    if (!Number.isSafeInteger(submissionId) || submissionId < 1) throw new Error('Invalid submission ID');
    this.submissionId = submissionId;
    this.finalResult = this.earlyResults.get(submissionId) ?? null;
    this.earlyResults.clear();
    return this.finalResult;
  }

  observe(message: VerdictMessage, receivedAt: number): FinalVerdict | null {
    if (this.finalResult || !Number.isSafeInteger(message.submissionId) || !terminalVerdicts.has(message.overallVerdict)) return null;
    const final = { ...message, receivedAt };
    if (this.submissionId === null) {
      if (!this.earlyResults.has(message.submissionId)) this.earlyResults.set(message.submissionId, final);
      return null;
    }
    if (message.submissionId !== this.submissionId) return null;
    this.finalResult = final;
    return final;
  }
}
