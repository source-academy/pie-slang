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

function declarationPattern(name: string, keywords: string): RegExp {
  const escaped = name.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  return new RegExp(`\\(\\s*(${keywords})\\s+${escaped}(?=[\\s)])`);
}

function declares(source: string, name: string): boolean {
  return declarationPattern(name, 'claim|define|define-tactically').test(source);
}

/** Index just past the form that opens at `start`, skipping comments and strings. */
function formEnd(source: string, start: number): number {
  let depth = 0;
  let inString = false;
  for (let i = start; i < source.length; i++) {
    const char = source[i];
    if (inString) {
      if (char === '\\') i++;
      else if (char === '"') inString = false;
    } else if (char === ';') {
      const newline = source.indexOf('\n', i);
      if (newline === -1) return source.length;
      i = newline;
    } else if (char === '"') {
      inString = true;
    } else if (char === '(') {
      depth++;
    } else if (char === ')') {
      depth--;
      if (depth === 0) return i + 1;
    }
  }
  return source.length;
}

/** Where the source finishes defining `name`, or -1 if it never does. */
function definitionEnd(source: string, name: string): number {
  const match = declarationPattern(name, 'define|define-tactically').exec(source);
  return match ? formEnd(source, match.index) : -1;
}

/** The prelude entries whose names the source does not declare itself. */
export function missingPrelude(source: string): PreludeEntry[] {
  return PRELUDE.filter((entry) => !declares(source, entry.name));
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
