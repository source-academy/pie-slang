import { findDeclaration } from '../utils/source-forms';

/**
 * Common definitions a proof usually starts from, so that a source file does
 * not have to spell out addition and multiplication every time.
 */
export interface PreludeEntry {
  name: string;
  source: string;
  /** Prelude names this entry's definition uses. */
  needs?: string[];
}

/** In dependency order: an entry may use the ones before it. */
export const PRELUDE: PreludeEntry[] = [
  {
    name: '+',
    source: `(claim + (-> Nat Nat Nat))
(define +
  (lambda (n m)
    (rec-Nat n
      m
      (lambda (n-1 +n-1)
        (add1 +n-1)))))`,
  },
  {
    name: '*',
    needs: ['+'],
    source: `(claim * (-> Nat Nat Nat))
(define *
  (lambda (n m)
    (rec-Nat n
      zero
      (lambda (n-1 *n-1)
        (+ m *n-1)))))`,
  },
  {
    name: 'double',
    source: `(claim double (-> Nat Nat))
(define double
  (lambda (n)
    (rec-Nat n
      zero
      (lambda (n-1 double-n-1)
        (add1 (add1 double-n-1))))))`,
  },
];

const PRELUDE_HEADING = '; Prelude: common definitions';

/** Where the source finishes defining `name`, or -1 if it never does. */
function definitionEnd(source: string, name: string): number {
  return findDeclaration(source, name, ['define', 'define-tactically'])?.end ?? -1;
}

/** The prelude entries whose names the source does not declare itself. */
export function missingPrelude(source: string): PreludeEntry[] {
  return PRELUDE.filter((entry) => !findDeclaration(source, entry.name, ['claim', 'define', 'define-tactically']));
}

/**
 * The source with every missing prelude entry added. Entries go in front,
 * except one that uses a name the source defines itself: that one goes right
 * after the source's definition, since Pie reads definitions in order.
 */
export function withPrelude(source: string): string {
  const missing = missingPrelude(source);
  if (missing.length === 0) return source;

  const inFront: PreludeEntry[] = [];
  // Entries to insert at an offset of the source, keyed by that offset.
  const after = new Map<number, PreludeEntry[]>();
  const offsetOf = new Map<string, number>();

  for (const entry of missing) {
    let offset = -1;
    for (const need of entry.needs ?? []) {
      offset = Math.max(offset, offsetOf.get(need) ?? definitionEnd(source, need));
    }
    offsetOf.set(entry.name, offset);
    if (offset === -1) inFront.push(entry);
    else after.set(offset, [...(after.get(offset) ?? []), entry]);
  }

  let result = '';
  let cursor = 0;
  for (const offset of [...after.keys()].sort((a, b) => a - b)) {
    const block = after.get(offset)!.map((entry) => entry.source).join('\n\n');
    result += `${source.slice(cursor, offset)}\n\n${block}`;
    cursor = offset;
  }
  result += source.slice(cursor);

  if (inFront.length === 0) return result;
  const block = [PRELUDE_HEADING, ...inFront.map((entry) => entry.source)].join('\n\n');
  return result.trim() ? `${block}\n\n${result}` : `${block}\n`;
}
