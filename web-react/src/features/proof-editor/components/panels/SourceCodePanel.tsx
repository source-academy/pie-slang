import { lazy, Suspense, useState, useCallback, useEffect, useRef } from 'react';
import { useGeneratedProofScript, useProofStore } from '../../store';
import { useExampleStore } from '../../store/example-store';
import { missingPrelude, withPrelude } from '../../data/prelude';
import { ProofPicker } from '../ProofPicker';
import type { Diagnostic } from '@/workers/diagnostics';
import type { GlobalEntry } from '@pie/protocol';

// Monaco is by far the largest part of the page, so it loads after the rest.
const PieSourceEditor = lazy(() =>
  import('../editor/PieSourceEditor').then((module) => ({ default: module.PieSourceEditor })),
);

interface SourceCodePanelProps {
  claims: GlobalEntry[];
  theorems: GlobalEntry[];
  selectedClaim: string | null;
  /** Starts a proof of the claim, replacing the session in progress. */
  onSelectClaim: (claimName: string) => void;
  isStarting: boolean;
  /** Why the last start failed. */
  startError: string | null;
  onDismissError: () => void;
  /** Whether the canvas shows a proof of the selected claim. */
  hasActiveSession: boolean;
  onCollapse?: () => void;
}

/**
 * Source rail: the Pie source in an editor that reports type errors while
 * typing, the claim to prove, and the problems found, each with its line.
 */
export function SourceCodePanel({
  claims,
  theorems,
  selectedClaim,
  onSelectClaim,
  isStarting,
  startError,
  onDismissError,
  hasActiveSession,
  onCollapse,
}: SourceCodePanelProps) {
  const [diagnostics, setDiagnostics] = useState<Diagnostic[]>([]);
  const revealLine = useRef<((line: number, column: number) => void) | null>(null);

  const sourceCode = useExampleStore((s) => s.exampleSource ?? '');
  const setExampleSource = useExampleStore((s) => s.setExampleSource);

  const generatedScript = useGeneratedProofScript();
  const isComplete = useProofStore((s) => s.isComplete);

  const handleRevealLine = useCallback((reveal: (line: number, column: number) => void) => {
    revealLine.current = reveal;
  }, []);

  const preludeToAdd = missingPrelude(sourceCode);
  const problemCount = diagnostics.length + (startError ? 1 : 0);

  return (
    <>
      <div className="pe-panel-head">
        {onCollapse && (
          <button
            className="pe-icon-btn"
            onClick={onCollapse}
            title="Collapse source panel"
            aria-label="Collapse source panel"
            style={{ marginLeft: -4, flexShrink: 0 }}
          >
            <svg width="12" height="12" viewBox="0 0 14 14" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round">
              <path d="M9 3L6 7l3 4" />
            </svg>
          </button>
        )}
        <h3>Source</h3>
        {isStarting
          ? <span className="pe-badge">Starting…</span>
          : problemCount > 0 && (
              <span className="pe-badge is-error">{problemCount} problem{problemCount !== 1 ? 's' : ''}</span>
            )}
        <div style={{ flex: 1 }} />
        <button
          className="pe-btn"
          onClick={() => setExampleSource(withPrelude(sourceCode))}
          disabled={isStarting || preludeToAdd.length === 0}
          title={
            preludeToAdd.length === 0
              ? 'The source already defines everything in the prelude'
              : `Insert definitions of ${preludeToAdd.map((entry) => entry.name).join(', ')} at the top`
          }
        >
          + Prelude
        </button>
      </div>

      <div className="pe-source-claim">
        <label htmlFor="proof-select">Claim</label>
        <ProofPicker
          claims={claims}
          theorems={theorems}
          selectedClaim={selectedClaim}
          onSelect={onSelectClaim}
          disabled={isStarting}
        />
        <button
          className="pe-btn primary"
          onClick={() => selectedClaim && onSelectClaim(selectedClaim)}
          disabled={isStarting || !selectedClaim}
          title="Discard the steps taken and start this proof again"
        >
          {hasActiveSession ? 'Restart' : 'Start proof'}
        </button>
      </div>

      {/* nokey: the canvas otherwise takes the space key for panning. */}
      <div className="pe-editor-frame nokey">
        <Suspense fallback={<div className="pe-editor-loading">Loading editor…</div>}>
          <PieSourceEditor
            value={sourceCode}
            onChange={setExampleSource}
            readOnly={isStarting}
            height="100%"
            onDiagnostics={setDiagnostics}
            onRevealLine={handleRevealLine}
          />
        </Suspense>
      </div>

      {(startError || diagnostics.length > 0) && (
        <div className="pe-diag-strip">
          <ul className="pe-diag-list">
            {startError && (
              <li className="pe-diag-row err">
                <span className="sev" />
                <span className="loc">proof</span>
                <span className="msg">
                  {startError}{' '}
                  <button className="pe-link" onClick={onDismissError}>Dismiss</button>
                </span>
              </li>
            )}
            {diagnostics.map((d, index) => (
              <li key={index}>
                <button
                  className={`pe-diag-row ${d.severity === 'error' ? 'err' : 'warn'}`}
                  onClick={() => revealLine.current?.(d.range.startLine, d.range.startColumn)}
                  title="Go to this line"
                >
                  <span className="sev" />
                  <span className="loc">{d.range.startLine}:{d.range.startColumn}</span>
                  <span className="msg">{d.message}</span>
                </button>
              </li>
            ))}
          </ul>
        </div>
      )}

      {hasActiveSession && generatedScript && (
        <details className="pe-script">
          <summary>
            <span>{isComplete ? 'Proof script' : 'Proof script so far'}</span>
            <CopyButton text={generatedScript} />
          </summary>
          <pre>{generatedScript}</pre>
        </details>
      )}
    </>
  );
}

function CopyButton({ text }: { text: string }) {
  const [result, setResult] = useState<'copied' | 'failed' | null>(null);

  useEffect(() => {
    if (!result) return;
    const timeout = setTimeout(() => setResult(null), 2000);
    return () => clearTimeout(timeout);
  }, [result]);

  return (
    <button
      className="pe-btn"
      aria-live="polite"
      onClick={(e) => {
        // The button is in a <summary>, which a click would toggle.
        e.preventDefault();
        navigator.clipboard.writeText(text).then(
          () => setResult('copied'),
          () => setResult('failed'),
        );
      }}
    >
      {result === 'copied' ? 'Copied' : result === 'failed' ? 'Copy failed' : 'Copy'}
    </button>
  );
}
