import { useState, useCallback, useRef } from 'react';
import { useProofSession } from '../../hooks/useProofSession';
import { useGeneratedProofScript } from '../../store';
import { useExampleStore } from '../../store/example-store';
import { missingPrelude, withPrelude } from '../../data/prelude';
import { PieSourceEditor } from '../editor/PieSourceEditor';
import { ProofPicker } from '../ProofPicker';
import type { Diagnostic } from '@/workers/diagnostics-worker';
import type { GlobalEntry } from '@pie/protocol';

interface SourceCodePanelProps {
  claims: GlobalEntry[];
  theorems: GlobalEntry[];
  selectedClaim: string | null;
  /** Starts a proof of the claim, replacing the session in progress. */
  onSelectClaim: (claimName: string) => void;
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
  onCollapse,
}: SourceCodePanelProps) {
  const [diagnostics, setDiagnostics] = useState<Diagnostic[]>([]);
  const revealLine = useRef<((line: number, column: number) => void) | null>(null);

  const sourceCode = useExampleStore((s) => s.exampleSource ?? '');
  const setExampleSource = useExampleStore((s) => s.setExampleSource);

  const { isLoading, error, clearError, hasActiveSession } = useProofSession();
  const generatedScript = useGeneratedProofScript();

  const handleSelectClaim = useCallback((claimName: string) => {
    clearError();
    onSelectClaim(claimName);
  }, [clearError, onSelectClaim]);

  const handleRevealLine = useCallback((reveal: (line: number, column: number) => void) => {
    revealLine.current = reveal;
  }, []);

  const preludeToAdd = missingPrelude(sourceCode);
  const badge = isLoading
    ? { className: 'pe-sync-badge syncing', label: 'Starting…' }
    : diagnostics.length > 0 || error
      ? { className: 'pe-sync-badge error', label: diagnostics.length > 0 ? `${diagnostics.length} problem${diagnostics.length !== 1 ? 's' : ''}` : 'Error' }
      : { className: 'pe-sync-badge', label: hasActiveSession ? 'Active' : 'Ready' };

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
        <span className={badge.className}>
          <span className="dot" />
          {badge.label}
        </span>
        <div style={{ flex: 1 }} />
        <button
          className="pe-btn"
          onClick={() => setExampleSource(withPrelude(sourceCode))}
          disabled={isLoading || preludeToAdd.length === 0}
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
          onSelect={handleSelectClaim}
          disabled={isLoading}
        />
        <button
          className="pe-btn primary"
          onClick={() => selectedClaim && handleSelectClaim(selectedClaim)}
          disabled={isLoading || !selectedClaim}
          title="Discard the steps taken and start this proof again"
        >
          {hasActiveSession ? 'Restart' : 'Start proof'}
        </button>
      </div>

      {/* nokey: the canvas otherwise takes the space key for panning. */}
      <div className="pe-editor-frame nokey">
        <PieSourceEditor
          value={sourceCode}
          onChange={setExampleSource}
          readOnly={isLoading}
          height="100%"
          onDiagnostics={setDiagnostics}
          onRevealLine={handleRevealLine}
        />
      </div>

      {(error || diagnostics.length > 0) && (
        <div className="pe-diag-strip">
          <ul className="pe-diag-list">
            {error && (
              <li className="pe-diag-row err">
                <span className="sev" />
                <span className="loc">proof</span>
                <span className="msg">
                  {error}{' '}
                  <button className="underline" onClick={clearError}>dismiss</button>
                </span>
              </li>
            )}
            {diagnostics.map((d, index) => (
              <li
                key={index}
                className={`pe-diag-row ${d.severity === 'error' ? 'err' : 'warn'}`}
                style={{ cursor: 'pointer' }}
                onClick={() => revealLine.current?.(d.range.startLine, d.range.startColumn)}
                title="Go to this line"
              >
                <span className="sev" />
                <span className="loc">{d.range.startLine}:{d.range.startColumn}</span>
                <span className="msg">{d.message}</span>
              </li>
            ))}
          </ul>
        </div>
      )}

      {hasActiveSession && generatedScript && (
        <details className="pe-script">
          <summary>
            <span>Proof script so far</span>
            <button
              className="pe-btn"
              onClick={(e) => {
                e.preventDefault();
                navigator.clipboard.writeText(generatedScript);
              }}
            >
              Copy
            </button>
          </summary>
          <pre>{generatedScript}</pre>
        </details>
      )}
    </>
  );
}
