export interface SourceForm {
  start: number;
  /** Index just past the closing bracket. */
  end: number;
}

/** The top-level forms of a Pie source. A form that is never closed runs to the end of the source. */
export function topLevelForms(source: string): SourceForm[] {
  const forms: SourceForm[] = [];
  let depth = 0;
  let start = 0;
  let i = 0;

  /** Index just past the next `closing`, or the end of the source. */
  const skipPast = (closing: string, from: number): number => {
    const found = source.indexOf(closing, from);
    return found === -1 ? source.length : found + closing.length;
  };

  while (i < source.length) {
    const char = source[i];
    if (char === ';') {
      i = skipPast('\n', i);
      continue;
    }
    if (char === '#' && source[i + 1] === '|') {
      i = skipPast('|#', i + 2);
      continue;
    }
    if (char === '"') {
      i++;
      while (i < source.length && source[i] !== '"') i += source[i] === '\\' ? 2 : 1;
    } else if (char === '(' || char === '[') {
      if (depth === 0) start = i;
      depth++;
    } else if ((char === ')' || char === ']') && depth > 0) {
      depth--;
      if (depth === 0) forms.push({ start, end: i + 1 });
    }
    i++;
  }

  if (depth > 0) forms.push({ start, end: source.length });
  return forms;
}

export type DeclarationKeyword = 'claim' | 'define' | 'define-tactically';

/** The first top-level form that declares exactly `name` with one of the keywords. */
export function findDeclaration(
  source: string,
  name: string,
  keywords: DeclarationKeyword[],
): SourceForm | undefined {
  // A Pie name can contain regex operators, as in `+` or `0+n=n`.
  const escaped = name.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  const pattern = new RegExp(`^[(\\[]\\s*(?:${keywords.join('|')})\\s+${escaped}(?=[\\s()\\[\\]";]|$)`);
  return topLevelForms(source).find((form) => pattern.test(source.slice(form.start, form.end)));
}
