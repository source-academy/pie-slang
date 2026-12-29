import type { languages } from 'monaco-editor';

/**
 * Pie for Monaco's tokenizer. One rule reads a whole name and then looks it up:
 * a Pie name may contain almost any character, so a pattern with word
 * boundaries would colour the `define` of `define-tactically`.
 */
export const PIE_MONARCH = {
  keywords: [
    'claim', 'define', 'define-tactically', 'check-same', 'data',
    'lambda', 'λ', 'the', 'TODO',
    'which-Nat', 'iter-Nat', 'rec-Nat', 'ind-Nat',
    'rec-List', 'ind-List', 'ind-Vec', 'ind-Either', 'ind-Absurd', 'ind-=',
    'replace', 'symm', 'cong', 'trans',
  ],
  types: [
    'U', 'Nat', 'Atom', 'Trivial', 'Absurd', 'Pair', 'Either', 'List', 'Vec', '=',
    '->', '→', 'Pi', 'Π', 'Sigma', 'Σ',
  ],
  constructors: [
    'zero', 'add1', 'same', 'sole', 'nil', '::', 'vecnil', 'vec::',
    'cons', 'car', 'cdr', 'head', 'tail', 'left', 'right',
  ],
  tactics: [
    'intro', 'exact', 'exists', 'split-Pair', 'go-Left', 'go-Right',
    'elim-Nat', 'elim-List', 'elim-Vec', 'elim-Either', 'elim-Equal', 'elim-Absurd',
    'apply', 'rewrite', 'then',
  ],
  tokenizer: {
    root: [
      [/;.*$/, 'comment'],
      [/#\|/, 'comment', '@blockComment'],
      [/"([^"\\]|\\.)*$/, 'string.invalid'],
      [/"/, 'string', '@string'],
      [/\d+(?=[\s()[\]";]|$)/, 'number'],
      [
        /[^\s()[\]";]+/,
        {
          cases: {
            '@keywords': 'keyword',
            '@types': 'type',
            '@constructors': 'variable',
            '@tactics': 'string',
            '@default': 'identifier',
          },
        },
      ],
      [/[()[\]]/, 'delimiter'],
    ],
    blockComment: [
      [/\|#/, 'comment', '@pop'],
      [/[^|]+|\|/, 'comment'],
    ],
    string: [
      [/[^\\"]+/, 'string'],
      [/\\./, 'string.escape'],
      [/"/, 'string', '@pop'],
    ],
  },
} satisfies languages.IMonarchLanguage;
