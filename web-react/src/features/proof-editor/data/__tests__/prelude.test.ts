import { describe, it, expect } from 'vitest';
import { evaluatePie } from '@pie/main';
import { PRELUDE, missingPrelude, withPrelude } from '../prelude';

describe('prelude', () => {
  it('type checks and computes', () => {
    const output = evaluatePie(`${withPrelude('')}\n(* 2 (double 3))`);
    expect(output).not.toMatch(/error/i);
    expect(output).toContain('12');
  });

  it('adds every entry to a source that declares none', () => {
    expect(missingPrelude('(claim one Nat)').map((e) => e.name)).toEqual(PRELUDE.map((e) => e.name));
  });

  it('leaves out what the source already declares', () => {
    const source = '(claim + (-> Nat Nat Nat))\n(define + (lambda (a b) a))';
    expect(missingPrelude(source).map((e) => e.name)).toEqual(['*', 'double']);
  });

  it('puts an entry after the source definition it uses', () => {
    const source = `; a ) in a comment
(claim + (-> Nat Nat Nat))
(define +
  (lambda (n m)
    (rec-Nat n m (lambda (n-1 +n-1) (add1 +n-1)))))
(claim four Nat)
(define four (* 2 2))`;
    const result = withPrelude(source);
    expect(result.indexOf('(define *')).toBeGreaterThan(result.indexOf('(define +'));
    expect(result.indexOf('(define *')).toBeLessThan(result.indexOf('(claim four'));
    const output = evaluatePie(`${result}\nfour`);
    expect(output).not.toMatch(/error|unknown/i);
    expect(output).toContain('4');
  });

  it('does not take a longer name for a prelude name', () => {
    expect(missingPrelude('(claim +zero Nat)').map((e) => e.name)).toContain('+');
  });

  it('changes nothing when applied twice', () => {
    const once = withPrelude('(claim one Nat)');
    expect(withPrelude(once)).toBe(once);
  });
});
