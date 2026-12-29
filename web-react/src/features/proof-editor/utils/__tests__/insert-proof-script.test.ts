import { describe, expect, it } from 'vitest';
import { insertProofScript } from '../insert-proof-script';

const script = (name: string, step = 'new') => `(define-tactically ${name}\n  ((exact ${step})))`;

describe('insertProofScript', () => {
  it('puts the proof right after its claim', () => {
    expect(insertProofScript('(claim a Nat)\n(claim b Nat)\n', 'a', script('a'))).toBe(
      `(claim a Nat)\n\n${script('a')}\n(claim b Nat)\n`,
    );
  });

  it('replaces the earlier proof of the claim, and changes nothing the second time', () => {
    const once = insertProofScript(`(claim a Nat)\n\n${script('a', 'old')}\n`, 'a', script('a'));
    expect(once).toBe(`(claim a Nat)\n\n${script('a')}\n`);
    expect(insertProofScript(once, 'a', script('a'))).toBe(once);
  });

  it.each([
    ['even', 'even-or-odd'],
    ['add', 'add-comm'],
    ['self-equal', 'self-equal-copy'],
  ])('leaves the proof of a longer name alone: %s, %s', (name, longer) => {
    const source = `(claim ${longer} Nat)\n${script(longer, 'kept')}\n(claim ${name} Nat)\n`;
    expect(insertProofScript(source, name, script(name))).toBe(
      `(claim ${longer} Nat)\n${script(longer, 'kept')}\n(claim ${name} Nat)\n\n${script(name)}\n`,
    );
  });

  it.each(['+', '*', '+-right-zero', 'n+0=n'])('replaces the proof of the claim %s', (name) => {
    const source = `(claim ${name} Nat)\n\n${script(name, 'old')}\n`;
    expect(insertProofScript(source, name, script(name))).toBe(`(claim ${name} Nat)\n\n${script(name)}\n`);
  });

  it('skips brackets and declarations in comments and strings', () => {
    const source = [
      '; (claim a Nat)',
      '#| (claim a Nat) |#',
      '( claim  a ; the ) is not the end',
      '  Nat)',
      '(define-tactically a ; nor is ) here',
      '  ((exact "a ) string")))',
      '(claim b Nat)',
    ].join('\n');
    expect(insertProofScript(source, 'a', script('a'))).toBe(
      [
        '; (claim a Nat)',
        '#| (claim a Nat) |#',
        '( claim  a ; the ) is not the end',
        '  Nat)',
        '',
        script('a'),
        '(claim b Nat)',
      ].join('\n'),
    );
  });

  it('appends the proof when the source no longer has the claim', () => {
    expect(insertProofScript('(claim b Nat)\n', 'a', script('a'))).toBe(`(claim b Nat)\n\n${script('a')}\n`);
  });
});
