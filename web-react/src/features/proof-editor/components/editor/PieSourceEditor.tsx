import { useCallback, useEffect, useRef, useState } from 'react';
import Editor, { type OnMount, type BeforeMount, type Monaco } from '@monaco-editor/react';
import { diagnosticsWorker } from '@/shared/lib/worker-client';
import type { Diagnostic as WorkerDiagnostic } from '@/workers/diagnostics-worker';

// ============================================
// Pie language registration helpers
// ============================================

// Guard via a property on the Monaco instance — survives HMR
// (module-level booleans get reset on HMR but the Monaco singleton persists).
const PIE_GUARD = '__pieCompletionsRegistered' as const;

function registerPieLanguage(monaco: Monaco) {
  // Register "pie" language if not already registered
  const langs = monaco.languages.getLanguages();
  if (langs.find((l: { id: string }) => l.id === 'pie')) return;

  monaco.languages.register({ id: 'pie' });

  monaco.languages.setMonarchTokensProvider('pie', {
    tokenizer: {
      root: [
        // Line comments
        [/;.*$/, 'comment'],
        // Strings
        [/"([^"\\]|\\.)*$/, 'string.invalid'],
        [/"/, 'string', '@string'],
        // Numbers
        [/\d+/, 'number'],
        // Keywords
        [
          /\b(claim|define|define-tactically|lambda|Pi|Sigma|the|rec-Nat|ind-Nat|ind-List|ind-Vec|ind-Either|ind-Absurd|replace|symm|cong|trans)\b/,
          'keyword',
        ],
        // Types
        [/\b(Nat|Atom|Trivial|Absurd|U|Pair|Either|List|Vec|->)\b/, 'type'],
        // Constructors / special values
        [/\b(zero|add1|same|sole|nil|vecnil|cons|car|cdr|left|right)\b/, 'variable'],
        // Tactics
        [/\b(intro|exact|split|exists|elim-Nat|elim-List|elim-Vec|elim-Either|elim-Equal|elim-Absurd|apply|then)\b/, 'string'],
        // Parentheses
        [/[()[\]]/, 'delimiter'],
        // Symbols / identifiers
        [/[a-zA-Z_][a-zA-Z0-9_\-?!*+/<>=]*/, 'identifier'],
      ],
      string: [
        [/[^\\"]+/, 'string'],
        [/\\./, 'string.escape'],
        [/"/, 'string', '@pop'],
      ],
    },
  });

  monaco.languages.setLanguageConfiguration('pie', {
    comments: {
      lineComment: ';',
    },
    brackets: [
      ['(', ')'],
      ['[', ']'],
    ],
    autoClosingPairs: [
      { open: '(', close: ')' },
      { open: '[', close: ']' },
      { open: '"', close: '"' },
    ],
    surroundingPairs: [
      { open: '(', close: ')' },
      { open: '[', close: ']' },
      { open: '"', close: '"' },
    ],
    // Pie identifiers commonly include symbolic characters like `+`, `-`, `:` and `=`.
    wordPattern: /[^\s()[\]"]+/g,
  });

  // Colours follow the interface palette in globals.css (the --pe-* variables);
  // Monaco themes cannot read CSS variables, so the values are repeated here.
  monaco.editor.defineTheme('pie-light', {
    base: 'vs',
    inherit: true,
    rules: [
      { token: 'keyword', foreground: '4363C7', fontStyle: 'bold' },
      { token: 'type', foreground: '0F8A5A' },
      { token: 'variable', foreground: 'B4770F' },
      { token: 'string', foreground: '6D4FC2' },
      { token: 'number', foreground: 'B4770F' },
      { token: 'comment', foreground: '9AA0A6', fontStyle: 'italic' },
      { token: 'identifier', foreground: '111418' },
      { token: 'delimiter', foreground: '9AA0A6' },
    ],
    colors: {
      'editor.background': '#FFFFFF',
      'editor.foreground': '#111418',
      'editor.lineHighlightBackground': '#F7F7F5',
      'editor.lineHighlightBorder': '#00000000',
      'editorLineNumber.foreground': '#C4C7CC',
      'editorLineNumber.activeForeground': '#6B7280',
      'editorCursor.foreground': '#111418',
      'editor.selectionBackground': '#DCE6FA',
      'editor.inactiveSelectionBackground': '#EDF1FB',
      'editorIndentGuide.background1': '#EDECE6',
      'editorBracketMatch.background': '#E7F5ED',
      'editorBracketMatch.border': '#0F8A5A55',
      'scrollbarSlider.background': '#11141814',
      'scrollbarSlider.hoverBackground': '#11141826',
      'editorWidget.background': '#FFFFFF',
      'editorWidget.border': '#E7E5DF',
      'editorSuggestWidget.selectedBackground': '#F2F2EE',
    },
  });
}

function registerPieCompletions(monaco: Monaco) {
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const guarded = monaco as any;
  if (guarded[PIE_GUARD]) return;
  guarded[PIE_GUARD] = true;

  monaco.languages.registerCompletionItemProvider('pie', {
    triggerCharacters: ['('],
    async provideCompletionItems(model: import('monaco-editor').editor.ITextModel, position: import('monaco-editor').Position) {
      const word = model.getWordUntilPosition(position);
      const range = {
        startLineNumber: position.lineNumber,
        endLineNumber: position.lineNumber,
        startColumn: word.startColumn,
        endColumn: word.endColumn,
      };

      const sourceCode = model.getValue();
      try {
        const items = await diagnosticsWorker.getCompletions(
          sourceCode,
          position.lineNumber,
          position.column
        );

        const { CompletionItemKind, CompletionItemInsertTextRule } = monaco.languages;
        const kindMap = {
          keyword: CompletionItemKind.Keyword,
          function: CompletionItemKind.Function,
          variable: CompletionItemKind.Variable,
          type: CompletionItemKind.Class,
        } as const;

        return {
          suggestions: items.map((item) => ({
            label: item.label,
            kind: kindMap[item.kind as keyof typeof kindMap] ?? CompletionItemKind.Text,
            detail: item.detail,
            insertText: item.insertText ?? item.label,
            insertTextRules: item.insertText
              ? CompletionItemInsertTextRule.InsertAsSnippet
              : undefined,
            range,
          })),
        };
      } catch {
        return { suggestions: [] };
      }
    },
  });
}

/** How long typing must pause before the source is checked again. */
const DIAGNOSTICS_DELAY_MS = 400;

interface PieSourceEditorProps {
  value: string;
  onChange: (value: string) => void;
  readOnly?: boolean;
  height?: string;
  /** Reports what the last check found. */
  onDiagnostics?: (diagnostics: WorkerDiagnostic[]) => void;
  /** Receives a function that moves the cursor to a line. */
  onRevealLine?: (reveal: (line: number, column: number) => void) => void;
}

/**
 * Monaco editor for Pie source: syntax highlighting, completions, and the
 * type checker's errors as markers while typing.
 */
export function PieSourceEditor({ value, onChange, readOnly, height = '200px', onDiagnostics, onRevealLine }: PieSourceEditorProps) {
  const editorRef = useRef<Parameters<OnMount>[0] | null>(null);
  const monacoRef = useRef<Parameters<OnMount>[1] | null>(null);
  const [isEditorReady, setIsEditorReady] = useState(false);

  const handleBeforeMount: BeforeMount = useCallback((monaco) => {
    registerPieLanguage(monaco);
    registerPieCompletions(monaco);
  }, []);

  const handleMount: OnMount = useCallback((editor, monaco) => {
    editorRef.current = editor;
    monacoRef.current = monaco;
    monaco.editor.setTheme('pie-light');
    onRevealLine?.((line, column) => {
      editor.revealLineInCenter(line);
      editor.setPosition({ lineNumber: line, column });
      editor.focus();
    });
    setIsEditorReady(true);
  }, [onRevealLine]);

  useEffect(() => {
    let isCancelled = false;
    const handle = window.setTimeout(async () => {
      const editor = editorRef.current;
      const monaco = monacoRef.current;
      if (!editor || !monaco) return;
      const model = editor.getModel();
      if (!model) return;
      try {
        const result = await diagnosticsWorker.checkSource(value);
        if (isCancelled) return;
        const diagnostics = result.diagnostics || [];
        monaco.editor.setModelMarkers(
          model,
          'pie',
          diagnostics.map((d: WorkerDiagnostic) => ({
            severity:
              d.severity === 'error'
                ? monaco.MarkerSeverity.Error
                : monaco.MarkerSeverity.Warning,
            message: d.message,
            startLineNumber: d.range.startLine,
            startColumn: d.range.startColumn,
            endLineNumber: d.range.endLine,
            endColumn: d.range.endColumn,
          })),
        );
        onDiagnostics?.(diagnostics);
      } catch {
        if (!isCancelled) {
          monaco.editor.setModelMarkers(model, 'pie', []);
          onDiagnostics?.([]);
        }
      }
    }, DIAGNOSTICS_DELAY_MS);
    return () => {
      isCancelled = true;
      window.clearTimeout(handle);
    };
  }, [value, isEditorReady, onDiagnostics]);

  return (
    <Editor
      height={height}
      language="pie"
      value={value}
      onChange={(next) => onChange(next ?? '')}
      beforeMount={handleBeforeMount}
      onMount={handleMount}
      options={{
        minimap: { enabled: false },
        bracketPairColorization: { enabled: false },
        guides: { indentation: false },
        overviewRulerLanes: 0,
        overviewRulerBorder: false,
        renderLineHighlight: 'line',
        scrollbar: { verticalScrollbarSize: 8, horizontalScrollbarSize: 8 },
        stickyScroll: { enabled: false },
        fontSize: 12.5,
        fontFamily: "'JetBrains Mono', ui-monospace, monospace",
        padding: { top: 10 },
        folding: false,
        lineDecorationsWidth: 8,
        lineNumbersMinChars: 3,
        lineNumbers: 'on',
        scrollBeyondLastLine: false,
        wordWrap: 'on',
        automaticLayout: true,
        suggestOnTriggerCharacters: true,
        quickSuggestions: { other: true, comments: false, strings: false },
        quickSuggestionsDelay: 50,
        acceptSuggestionOnCommitCharacter: false,
        acceptSuggestionOnEnter: 'off',
        tabCompletion: 'on',
        wordBasedSuggestions: 'off',
        suggest: {
          showWords: false,
          showSnippets: false,
          filterGraceful: true,
        },
        tabSize: 2,
        insertSpaces: true,
        readOnly,
      }}
    />
  );
}
