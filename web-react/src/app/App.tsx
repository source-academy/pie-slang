import { useEffect, useCallback, useState, useRef } from 'react';
import { Providers } from './providers';
import { ProofCanvas } from '@/features/proof-editor/components/ProofCanvas';
import { DetailPanel } from '@/features/proof-editor/components/panels/DetailPanel';
import { TacticPalette } from '@/features/proof-editor/components/panels/TacticPalette';
import { SourceCodePanel } from '@/features/proof-editor/components/panels/SourceCodePanel';
import { AISettingsPanel } from '@/features/proof-editor/components/panels/AISettingsPanel';
import { useProofSession } from '@/features/proof-editor/hooks/useProofSession';
import { useKeyboardShortcuts } from '@/features/proof-editor/hooks/useKeyboardShortcuts';
import { useProofStore } from '@/features/proof-editor/store';
import { useExampleStore } from '@/features/proof-editor/store/example-store';
import { useMetadataStore } from '@/features/proof-editor/store/metadata-store';
import { setApplyTacticCallback, type ApplyTacticOptions } from '@/features/proof-editor/utils/tactic-callback';
import { generateProofScript } from '@/features/proof-editor/utils/generate-proof-script';
import { EXAMPLES } from '@/features/proof-editor/data/examples';
import type { GlobalEntry } from '@pie/protocol';

const SOURCE_COLLAPSED_KEY = 'pie.sourceCollapsed';

function readSourceCollapsed(): boolean {
  try {
    return localStorage.getItem(SOURCE_COLLAPSED_KEY) === '1';
  } catch {
    return false;
  }
}

function writeSourceCollapsed(collapsed: boolean) {
  try {
    localStorage.setItem(SOURCE_COLLAPSED_KEY, collapsed ? '1' : '0');
  } catch {
    // Storage can be unavailable (private mode); the choice then lasts for the visit.
  }
}

function AppContent() {
  const { applyTactic, startSession, scan, sessionId } = useProofSession();
  const updateNode = useProofStore((s) => s.updateNode);
  const nodes = useProofStore((s) => s.nodes);
  const isComplete = useProofStore((s) => s.isComplete);
  const getProofTreeForWorker = useProofStore((s) => s.getProofTreeForWorker);
  const setManualPosition = useProofStore((s) => s.setManualPosition);
  const [sourceCollapsed, setSourceCollapsed] = useState(readSourceCollapsed);
  const [aiPanelOpen, setAiPanelOpen] = useState(false);
  const [foundClaims, setFoundClaims] = useState<GlobalEntry[]>([]);
  const [foundTheorems, setFoundTheorems] = useState<GlobalEntry[]>([]);
  const [selectedProof, setSelectedProof] = useState<string | null>(null);
  // Track previous claims list (used by scan effect)
  const prevFoundClaimsRef = useRef<GlobalEntry[]>([]);

  // Use keyboard shortcuts hook
  useKeyboardShortcuts();

  // Use example store
  const selectedExample = useExampleStore((s) => s.selectedExample);
  const selectExample = useExampleStore((s) => s.selectExample);
  const exampleSource = useExampleStore((s) => s.exampleSource);

  const setExampleSource = useExampleStore((s) => s.setExampleSource);

  // Use metadata store for global context
  const globalContext = useMetadataStore((s) => s.globalContext);
  const activeClaimName = useProofStore((s) => s.claimName);

  const setSourcePanelCollapsed = useCallback((collapsed: boolean) => {
    setSourceCollapsed(collapsed);
    writeSourceCollapsed(collapsed);
  }, []);

  const handleSelectProof = useCallback(async (proofName: string) => {
    if (!exampleSource) return;

    setSelectedProof(proofName);
    try {
      await startSession(exampleSource, proofName);
    } catch (e) {
      console.error("Failed to start session:", e);
    }
  }, [exampleSource, startSession]);

  // No auto-switch: when a proof completes, stay on the completed proof.
  // User manually selects the next proof from the ProofPicker dropdown,
  // or drags proven theorems from the Theorem Library onto the canvas.

  // Scan whenever example source changes, debounced to avoid scanning on every keystroke
  useEffect(() => {
    if (!exampleSource) return;

    const timeoutId = setTimeout(() => {
      scan(exampleSource).then((result) => {
        setFoundClaims(result.claims);
        setFoundTheorems(result.theorems);
        prevFoundClaimsRef.current = result.claims;

        // Check if the currently selected proof is still in the file
        const isCurrentStillValid =
          selectedProof &&
          (result.claims.some(c => c.name === selectedProof) ||
            result.theorems.some(t => t.name === selectedProof));

        // If not valid, or not set, try to select something
        if (!isCurrentStillValid) {
          const preferred = useExampleStore.getState().exampleClaim;
          const isInSource = (name: string) =>
            result.claims.some(c => c.name === name) ||
            result.theorems.some(t => t.name === name);
          if (preferred && isInSource(preferred)) {
            handleSelectProof(preferred);
          } else if (result.claims.length > 0) {
            handleSelectProof(result.claims[0].name);
          } else if (result.theorems.length > 0) {
            handleSelectProof(result.theorems[0].name);
          } else {
            setSelectedProof(null);
          }
        }
      });
    }, 500); // 500ms debounce

    return () => clearTimeout(timeoutId);
  }, [exampleSource, scan, selectedProof, handleSelectProof]);
  // Set up the global callback for tactic application
  const handleApplyTactic = useCallback(async (options: ApplyTacticOptions) => {
    const { goalId, tacticType, params, tacticNodeId } = options;

    // Transfer tactic node position to the new tactic ID before sync
    // The new tactic will be created with ID "tactic-for-{goalId}"
    if (tacticNodeId) {
      const tacticNode = nodes.find(n => n.id === tacticNodeId);
      if (tacticNode) {
        const newTacticId = `tactic-for-${goalId}`;
        setManualPosition(newTacticId, { ...tacticNode.position });
      }
    }

    try {
      const result = await applyTactic(goalId, tacticType, params);

      if (result.success) {
        // Success: clear any previous error on the goal node
        updateNode(goalId, { lastTacticError: undefined, lastFailedTactic: undefined });
      } else {
        // Failure: update tactic node with error status
        const errorMsg = result.error || 'Tactic application failed';

        // Propagate error to the goal node for canvas visualization
        const tacticLabel = params.expression || params.variableName
          ? `${tacticType} ${params.expression || params.variableName}`
          : tacticType;
        updateNode(goalId, {
          lastTacticError: result.errorDetail || { kind: 'generic', message: errorMsg },
          lastFailedTactic: tacticLabel,
        });

        // If we have a tactic node ID, update its status to error
        if (tacticNodeId) {
          updateNode(tacticNodeId, {
            status: 'error',
            errorMessage: errorMsg,
            errorDetail: result.errorDetail,
          });
        }
      }
    } catch (e) {
      const errorMsg = e instanceof Error ? e.message : String(e);

      // Propagate error to goal node
      updateNode(goalId, {
        lastTacticError: { kind: 'generic', message: errorMsg },
        lastFailedTactic: tacticType,
      });

      // If we have a tactic node ID, update its status to error
      if (tacticNodeId) {
        updateNode(tacticNodeId, {
          status: 'error',
          errorMessage: errorMsg,
          errorDetail: { kind: 'generic', message: errorMsg },
        });
      }
    }
  }, [applyTactic, updateNode, nodes, setManualPosition]);

  // Register the callback when component mounts
  useEffect(() => {
    setApplyTacticCallback(handleApplyTactic);
    return () => setApplyTacticCallback(null);
  }, [handleApplyTactic]);

  const handleExportScript = useCallback(() => {
    if (!selectedProof || !sessionId || !exampleSource) return;

    // Get current proof tree state
    const currentTree = getProofTreeForWorker();

    if (!currentTree) {
      console.warn('Cannot export script: No proof tree available');
      return;
    }

    // Generate script from current tree
    const scriptStr = generateProofScript(currentTree, selectedProof);

    // Remove existing define-tactically block for this proof
    let currentSource = exampleSource;
    const defineRegex = new RegExp(`\\(\\s*define-tactically\\s+${selectedProof}\\b`);
    let dMatch = currentSource.match(defineRegex);
    while (dMatch) {
      let parens = 0;
      let started = false;
      let inString = false;
      let inComment = false;
      let i = dMatch.index!;
      for (; i < currentSource.length; i++) {
        const char = currentSource[i];
        if (inComment) { if (char === '\n') inComment = false; continue; }
        if (inString) { if (char === '"' && currentSource[i - 1] !== '\\') inString = false; continue; }
        if (char === ';') { inComment = true; continue; }
        if (char === '"') { inString = true; continue; }
        if (char === '(') { parens++; started = true; }
        else if (char === ')') { parens--; }
        if (started && parens === 0) break;
      }
      currentSource = currentSource.slice(0, dMatch.index!) + currentSource.slice(i + 1);
      dMatch = currentSource.match(defineRegex);
    }

    // Insert new define-tactically block
    let newSource = '';
    const claimRegex = new RegExp(`\\(\\s*claim\\s+${selectedProof}\\b`);
    const cMatch = currentSource.match(claimRegex);
    if (!cMatch) {
      newSource = currentSource + '\n\n' + scriptStr + '\n';
    } else {
      let parens = 0;
      let started = false;
      let inString = false;
      let inComment = false;
      let i = cMatch.index!;
      for (; i < currentSource.length; i++) {
        const char = currentSource[i];
        if (inComment) { if (char === '\n') inComment = false; continue; }
        if (inString) { if (char === '"' && currentSource[i - 1] !== '\\') inString = false; continue; }
        if (char === ';') { inComment = true; continue; }
        if (char === '"') { inString = true; continue; }
        if (char === '(') { parens++; started = true; }
        else if (char === ')') { parens--; }
        if (started && parens === 0) break;
      }
      const insertPos = i + 1;
      newSource = currentSource.slice(0, insertPos) + '\n\n' + scriptStr + '\n' + currentSource.slice(insertPos);
    }

    setExampleSource(newSource);
  }, [exampleSource, selectedProof, sessionId, getProofTreeForWorker, setExampleSource]);

  const openGoals = nodes.filter(
    (n) => n.type === 'goal' && (n.data as { status?: string }).status !== 'completed',
  ).length;

  return (
    <div className="pe-app">
      <header className="pe-topbar">
        <div className="pe-brand">
          <span className="pe-brand-pi">π</span>
          <span className="pe-brand-name">Pie</span>
          <span className="pe-brand-sub">· Proof Editor</span>
        </div>

        <div className="pe-sep" />

        <div style={{ display: 'flex', alignItems: 'center', gap: 6 }}>
          <label htmlFor="example-select" className="pe-tb-label">Example</label>
          <select
            id="example-select"
            className="pe-select"
            value={selectedExample}
            onChange={(e) => selectExample(e.target.value)}
          >
            <option value="">-- Select --</option>
            {EXAMPLES.map((ex) => (
              <option key={ex.id} value={ex.id}>{ex.name}</option>
            ))}
          </select>
        </div>

        {sessionId && (
          <div className="pe-session-chip">
            <span className="chip-dot" />
            <span className="chip-muted">{isComplete ? 'proved' : 'proving'}</span>
            <span className="chip-claim">{activeClaimName || '—'}</span>
          </div>
        )}

        <div className="pe-tb-right">
          {selectedProof && isComplete && (
            <button className="pe-btn primary" onClick={handleExportScript}>
              Export proof
            </button>
          )}
          <button
            className="pe-btn"
            onClick={() => setAiPanelOpen((open) => !open)}
            aria-expanded={aiPanelOpen}
          >
            AI hints
          </button>
        </div>
      </header>

      <div className={`pe-main${sourceCollapsed ? ' source-collapsed' : ''}`}>
        <button
          className="pe-source-stub"
          onClick={() => setSourcePanelCollapsed(false)}
          title="Expand source panel"
          aria-label="Expand source panel"
        >
          <svg width="14" height="14" viewBox="0 0 14 14" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round">
            <path d="M5 3l3 4-3 4" />
          </svg>
        </button>

        <section className="pe-source">
          <SourceCodePanel
            claims={foundClaims}
            theorems={foundTheorems}
            selectedClaim={selectedProof}
            onSelectClaim={handleSelectProof}
            onCollapse={() => setSourcePanelCollapsed(true)}
          />
        </section>

        <section className="pe-tactics">
          <TacticPalette />
        </section>

        <section className="pe-canvas-wrap">
          <div className="pe-canvas-head">
            <div className="pe-breadcrumb">
              <span>{activeClaimName || 'proof'}</span>
              {sessionId && (
                <>
                  <svg width="10" height="10" viewBox="0 0 10 10" fill="none" stroke="#aaa" strokeWidth="1.6">
                    <path d="M3.5 2l3 3-3 3" />
                  </svg>
                  <span style={{ color: openGoals > 0 ? 'var(--pe-goal-current)' : 'var(--pe-ok)' }}>
                    {openGoals > 0 ? `${openGoals} open goal${openGoals !== 1 ? 's' : ''}` : 'complete'}
                  </span>
                </>
              )}
            </div>
          </div>
          <div style={{ flex: 1, minHeight: 0 }}>
            <ProofCanvas />
          </div>
        </section>

        <section className="pe-detail">
          <DetailPanel
            definitions={globalContext.definitions}
            theorems={globalContext.theorems}
          />
        </section>
      </div>

      {aiPanelOpen && (
        <>
          <div
            style={{ position: 'fixed', inset: 0, zIndex: 39 }}
            onClick={() => setAiPanelOpen(false)}
          />
          <div className="pe-modal-overlay" style={{ pointerEvents: 'none' }}>
            <div className="pe-modal-panel" style={{ pointerEvents: 'auto' }}>
              <div className="pe-modal-head">
                <h3>AI hints</h3>
                <button
                  className="pe-icon-btn"
                  onClick={() => setAiPanelOpen(false)}
                  aria-label="Close AI hints settings"
                  style={{ border: 'none', background: 'none' }}
                >
                  <svg width="12" height="12" viewBox="0 0 12 12" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round">
                    <path d="M2 2l8 8M10 2L2 10" />
                  </svg>
                </button>
              </div>
              <div className="pe-modal-body">
                <AISettingsPanel inModal />
              </div>
            </div>
          </div>
        </>
      )}
    </div>
  );
}

export function App() {
  return (
    <Providers>
      <AppContent />
    </Providers>
  );
}
