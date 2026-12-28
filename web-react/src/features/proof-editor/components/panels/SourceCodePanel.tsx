import { useState, useCallback, useEffect } from 'react';
import { useProofSession } from '../../hooks/useProofSession';
import { useGeneratedProofScript } from '../../store';
import { useExampleStore } from '../../store/example-store';
import { PieSourceEditor } from '../editor/PieSourceEditor';

/**
 * Sample Pie source code for demonstration.
 */
const SAMPLE_SOURCE = `; Define addition function
(claim + (-> Nat Nat Nat))
(define +
  (lambda (n m)
    (rec-Nat n
      m
      (lambda (n-1 +n-1)
        (add1 +n-1)))))

; Prove that n = n for all Nat
(claim reflexivity
  (Pi ((n Nat))
    (= Nat n n)))
`;

/**
 * SourceCodePanel - Collapsible panel for entering Pie source code and starting proofs.
 *
 * Features:
 * - Monaco editor for Pie source code (claims, definitions), with live type errors
 * - Input field for claim name to prove
 * - "Start Proof" button
 * - Auto-collapses after starting proof
 * - Shows loading and error states
 * - Displays generated proof script
 */
export function SourceCodePanel() {
  const [isExpanded, setIsExpanded] = useState(true);
  const [problemCount, setProblemCount] = useState(0);

  // Get example from store
  const selectedExample = useExampleStore((s) => s.selectedExample);
  const sourceCode = useExampleStore((s) => s.exampleSource ?? SAMPLE_SOURCE);
  const claimName = useExampleStore((s) => s.exampleClaim ?? 'reflexivity');
  const setExampleSource = useExampleStore((s) => s.setExampleSource);
  const setExampleClaim = useExampleStore((s) => s.setExampleClaim);

  // Expand panel when a new example is selected from the dropdown
  useEffect(() => {
    if (selectedExample) {
      setIsExpanded(true);
    }
  }, [selectedExample]);

  const {
    startSession,
    isLoading,
    error,
    clearError,
    hasActiveSession,
    claimType,
  } = useProofSession();

  // Get the generated proof script from the store
  const generatedScript = useGeneratedProofScript();

  const handleStartProof = useCallback(async () => {
    if (!sourceCode.trim() || !claimName.trim()) {
      return;
    }

    try {
      await startSession(sourceCode, claimName);
      // Auto-collapse on success
      setIsExpanded(false);
    } catch (e) {
      // Error is already set in the hook
      console.error('Failed to start proof:', e);
    }
  }, [sourceCode, claimName, startSession]);

  const handleToggle = useCallback(() => {
    setIsExpanded((prev) => !prev);
  }, []);

  return (
    <div className="border-b bg-card">
      {/* Header - always visible */}
      <div
        className="flex cursor-pointer items-center justify-between px-4 py-2 hover:bg-muted/50"
        onClick={handleToggle}
      >
        <div className="flex items-center gap-2">
          <span className="text-lg">{isExpanded ? '▼' : '▶'}</span>
          <span className="font-medium">Source Code</span>
          {hasActiveSession && claimType && (
            <span className="ml-2 rounded bg-green-100 px-2 py-0.5 text-xs text-green-800">
              Proving: {claimName}
            </span>
          )}
        </div>
        {hasActiveSession && (
          <span className="text-sm text-muted-foreground">
            Click to {isExpanded ? 'collapse' : 'expand'}
          </span>
        )}
      </div>

      {/* Collapsible content */}
      {isExpanded && (
        <div className="border-t px-4 pb-4 pt-2">
          <div className="grid grid-cols-1 gap-4 lg:grid-cols-3">
            {/* Source code text area */}
            <div className="lg:col-span-2">
              <label className="mb-1 block text-sm font-medium text-muted-foreground">
                Pie Source Code
              </label>
              <div className="nokey overflow-hidden rounded-md border">
                <PieSourceEditor
                  value={sourceCode}
                  onChange={setExampleSource}
                  readOnly={isLoading}
                  onProblemCount={setProblemCount}
                />
              </div>
              {problemCount > 0 && (
                <p className="mt-1 text-xs text-destructive">
                  {problemCount} problem{problemCount > 1 ? 's' : ''} in source: hover a red underline for the message.
                </p>
              )}
            </div>

            {/* Claim name and button */}
            <div className="flex flex-col gap-3">
              <div>
                <label className="mb-1 block text-sm font-medium text-muted-foreground">
                  Claim to Prove
                </label>
                <input
                  type="text"
                  className="w-full rounded-md border bg-background px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                  placeholder="e.g., +zero-identity"
                  value={claimName}
                  onChange={(e) => setExampleClaim(e.target.value)}
                  disabled={isLoading}
                />
              </div>

              <button
                className="rounded-md bg-primary px-4 py-2 text-sm font-medium text-primary-foreground hover:bg-primary/90 disabled:cursor-not-allowed disabled:opacity-50"
                onClick={handleStartProof}
                disabled={isLoading || !sourceCode.trim() || !claimName.trim()}
              >
                {isLoading ? (
                  <span className="flex items-center justify-center gap-2">
                    <span className="h-4 w-4 animate-spin rounded-full border-2 border-current border-t-transparent" />
                    Starting...
                  </span>
                ) : hasActiveSession ? (
                  'Restart Proof'
                ) : (
                  'Start Proof'
                )}
              </button>

              {/* Error display */}
              {error && (
                <div className="rounded-md border border-destructive/50 bg-destructive/10 p-2">
                  <div className="flex items-start justify-between gap-2">
                    <p className="text-xs text-destructive">{error}</p>
                    <button
                      className="text-xs text-destructive hover:underline"
                      onClick={(e) => {
                        e.stopPropagation();
                        clearError();
                      }}
                    >
                      Dismiss
                    </button>
                  </div>
                </div>
              )}

              {/* Success indicator */}
              {hasActiveSession && !error && (
                <div className="rounded-md border border-green-200 bg-green-50 p-2">
                  <p className="text-xs text-green-800">
                    ✓ Proof session active
                  </p>
                  {claimType && (
                    <p className="mt-1 truncate font-mono text-xs text-green-700">
                      Type: {claimType}
                    </p>
                  )}
                </div>
              )}
            </div>
          </div>

          {/* Generated proof script - shown when proof is active */}
          {hasActiveSession && generatedScript && (
            <div className="mt-4 border-t pt-4">
              <div className="mb-2 flex items-center justify-between">
                <label className="text-sm font-medium text-muted-foreground">
                  Generated Proof Script
                </label>
                <button
                  className="rounded bg-secondary px-2 py-1 text-xs hover:bg-secondary/80"
                  onClick={(e) => {
                    e.stopPropagation();
                    navigator.clipboard.writeText(generatedScript);
                  }}
                  title="Copy to clipboard"
                >
                  Copy
                </button>
              </div>
              <pre className="max-h-48 overflow-auto rounded-md border bg-muted/50 p-3 font-mono text-sm">
                {generatedScript}
              </pre>
            </div>
          )}
        </div>
      )}
    </div>
  );
}
