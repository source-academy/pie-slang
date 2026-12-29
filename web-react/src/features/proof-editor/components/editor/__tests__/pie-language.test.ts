import { describe, expect, it } from 'vitest';
import { TACTIC_NAMES } from '@/workers/diagnostics';
import { PIE_MONARCH } from '../pie-language';

const { root } = PIE_MONARCH.tokenizer;

/** The colour of the token the source starts with, by the first rule that matches there, as Monaco picks it. */
function firstToken(source: string): { text: string; token: string } {
  for (const [pattern, action] of root) {
    const match = new RegExp(`^(?:${(pattern as RegExp).source})`).exec(source);
    if (!match) continue;
    if (typeof action === 'string') return { text: match[0], token: action };
    for (const [list, token] of Object.entries(action.cases)) {
      const names = PIE_MONARCH[list.slice(1) as 'keywords' | 'types' | 'constructors' | 'tactics'];
      if (list === '@default' || (names as string[]).includes(match[0])) return { text: match[0], token };
    }
  }
  throw new Error(`No rule matches ${source}`);
}

describe('Pie highlighting', () => {
  it.each([
    ['define-tactically', 'keyword'],
    ['λ', 'keyword'],
    ['->', 'type'],
    ['Π', 'type'],
    ['12', 'number'],
    ['left', 'variable'],
    ['left-identity', 'identifier'],
    ['add1-fn', 'identifier'],
    ['0+n=n', 'identifier'],
    ['+-right-zero', 'identifier'],
  ])('reads %s as one %s', (name, token) => {
    expect(firstToken(`${name} Nat)`)).toEqual({ text: name, token });
  });

  it('colours every tactic the editor offers', () => {
    for (const { label } of TACTIC_NAMES) {
      expect(firstToken(label), label).toEqual({ text: label, token: 'string' });
    }
  });
});
