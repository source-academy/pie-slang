import { useEffect, useCallback, useState, useRef } from 'react';
import { Providers } from './providers';
import { ProofCanvas } from '@/features/proof-editor/components/ProofCanvas';
import { DetailPanel } from '@/features/proof-editor/components/panels/DetailPanel';
import { TacticPalette } from '@/features/proof-editor/components/panels/TacticPalette';
import { SourceCodePanel } from '@/features/proof-editor/components/panels/SourceCodePanel';
import { AISettingsPanel } from '@/features/proof-editor/components/panels/AISettingsPanel';
import { useProofSession } from '@/features/proof-editor/hooks/useProofSession';
import { useProofStore } from '@/features/proof-editor/store';
import { useExampleStore } from '@/features/proof-editor/store/example-store';
import { useMetadataStore } from '@/features/proof-editor/store/metadata-store';
import { setApplyTacticCallback, type ApplyTacticOptions } from '@/features/proof-editor/utils/tactic-callback';
import { chooseClaim } from '@/features/proof-editor/utils/choose-claim';
import { acceptsTactic } from '@/features/proof-editor/utils/goal-status';
import { Dialog } from '@/shared/components/Dialog';
import { useMediaQuery } from '@/shared/lib/use-media-query';
import { EXAMPLES, EXAMPLE_CATEGORIES } from '@/features/proof-editor/data/examples';
import { cn } from '@/shared/lib/utils';
import type { GlobalEntry } from '@pie/protocol';

/** How long typing must pause before the claims are listed again. */
const SCAN_DELAY_MS = 500;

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
  const { isLoading, error, clearError, applyTactic, startSession, scan, sessionId } = useProofSession();
  const updateNode = useProofStore((s) => s.updateNode);
  const nodes = useProofStore((s) => s.nodes);
  const isComplete = useProofStore((s) => s.isComplete);
  const setManualPosition = useProofStore((s) => s.setManualPosition);
  const [sourceCollapsed, setSourceCollapsed] = useState(readSourceCollapsed);
  // On a narrow screen a side panel opens over the canvas, so it starts closed
  // whatever was chosen for a wide one. The widths match the queries in globals.css.
  const isSourceOverlay = useMediaQuery('(max-width: 1100px)');
  const isDetailOverlay = useMediaQuery('(max-width: 900px)');
  const [sourceOverlayOpen, setSourceOverlayOpen] = useState(false);
  const [detailOverlayOpen, setDetailOverlayOpen] = useState(false);
  const isSourceOpen = isSourceOverlay ? sourceOverlayOpen : !sourceCollapsed;
  const isDetailOpen = !isDetailOverlay || detailOverlayOpen;
  const [aiPanelOpen, setAiPanelOpen] = useState(false);
  const [foundClaims, setFoundClaims] = useState<GlobalEntry[]>([]);
  const [hasScanned, setHasScanned] = useState(false);
  const [foundTheorems, setFoundTheorems] = useState<GlobalEntry[]>([]);
  const [selectedProof, setSelectedProof] = useState<string | null>(null);
  // For the scan, which reads the choice when it finishes but must not run again because of it.
  const selectedProofRef = useRef(selectedProof);
  useEffect(() => {
    selectedProofRef.current = selectedProof;
  }, [selectedProof]);

  // Use example store
  const selectedExample = useExampleStore((s) => s.selectedExample);
  const selectExample = useExampleStore((s) => s.selectExample);
  const exampleSource = useExampleStore((s) => s.exampleSource);

  // Use metadata store for global context
  const globalContext = useMetadataStore((s) => s.globalContext);
  const activeClaimName = useProofStore((s) => s.claimName);

  const isSelectedProofOpen = sessionId !== null && activeClaimName === selectedProof;

  const setSourceOpen = (isOpen: boolean) => {
    if (isSourceOverlay) {
      setSourceOverlayOpen(isOpen);
      return;
    }
    setSourceCollapsed(!isOpen);
    writeSourceCollapsed(!isOpen);
  };

  const handleSelectProof = useCallback(async (proofName: string) => {
    if (!exampleSource) return;

    setSelectedProof(proofName);
    await startSession(exampleSource, proofName);
  }, [exampleSource, startSession]);

  // No auto-switch: when a proof completes, stay on the completed proof.
  // User manually selects the next proof from the ProofPicker dropdown,
  // or drags proven theorems from the Theorem Library onto the canvas.

  const handleSelectExample = useCallback((exampleId: string) => {
    // Examples share claim names, so a claim chosen in the last one must not count as chosen here.
    setSelectedProof(null);
    selectExample(exampleId);
  }, [selectExample]);

  useEffect(() => {
    let isCancelled = false;

    const timeoutId = setTimeout(async () => {
      // The source does not parse while a form is half typed. What was found last
      // then stays, or the proof in progress would be dropped with it.
      const result = await scan(exampleSource ?? '').catch(() => null);
      if (isCancelled) return;
      setHasScanned(true);
      if (!result) return;
      setFoundClaims(result.claims);
      setFoundTheorems(result.theorems);

      const chosen = chooseClaim(result, selectedProofRef.current, useExampleStore.getState().exampleClaim);
      if (chosen === selectedProofRef.current) return;
      if (chosen !== null) void handleSelectProof(chosen);
      else setSelectedProof(null);
    }, SCAN_DELAY_MS);

    return () => {
      isCancelled = true;
      clearTimeout(timeoutId);
    };
  }, [exampleSource, scan, handleSelectProof]);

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
      if (!result) return;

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

  const goalStatuses = nodes.flatMap((n) => (n.type === 'goal' ? [n.data.status] : []));
  const openCount = goalStatuses.filter(acceptsTactic).length;
  const todoCount = goalStatuses.filter((status) => status === 'todo').length;
  const progress = [
    openCount > 0 && `${openCount} open goal${openCount !== 1 ? 's' : ''}`,
    todoCount > 0 && `${todoCount} todo`,
    openCount === 0 && todoCount === 0 && 'Proved',
  ].filter(Boolean).join(', ');

  return (
    <div className="pe-app">
      <header className="pe-topbar">
        <div className="pe-brand">
          <span className="pe-brand-pi">π</span>
          <span className="pe-brand-name">Pie</span>
          <span className="pe-brand-sub">· Proof Editor</span>
        </div>

        <div className="pe-sep" />

        <div className="pe-tb-example">
          <label htmlFor="example-select" className="pe-tb-label">Example</label>
          <select
            id="example-select"
            className="pe-select"
            value={selectedExample}
            onChange={(e) => handleSelectExample(e.target.value)}
          >
            <option value="">Starter example</option>
            {EXAMPLE_CATEGORIES.map((category) => (
              <optgroup key={category} label={category}>
                {EXAMPLES.filter((ex) => ex.category === category).map((ex) => (
                  <option key={ex.id} value={ex.id}>{ex.name}</option>
                ))}
              </optgroup>
            ))}
          </select>
        </div>

        <div className="pe-tb-right">
          <button
            className="pe-btn"
            onClick={() => setAiPanelOpen(true)}
            aria-haspopup="dialog"
          >
            AI hints
          </button>
        </div>
      </header>

      <div
        className={cn('pe-main', !isSourceOpen && 'source-collapsed', !isDetailOpen && 'detail-collapsed')}
      >
        <button
          className="pe-stub source"
          onClick={() => setSourceOpen(!isSourceOpen)}
          title="Source"
          aria-label="Source panel"
          aria-expanded={isSourceOpen}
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
            isStarting={isLoading}
            startError={error}
            onDismissError={clearError}
            hasActiveSession={isSelectedProofOpen}
            onCollapse={() => setSourceOpen(false)}
          />
        </section>

        <section className="pe-tactics">
          <TacticPalette />
        </section>

        <section className="pe-canvas-wrap">
          <div className="pe-canvas-head">
            <span className="claim">{activeClaimName ?? 'Proof'}</span>
            {sessionId && (
              <span className={cn('progress', isComplete && todoCount === 0 && 'proved')} role="status">
                {progress}{isComplete && '. The script was added to the source.'}
              </span>
            )}
          </div>
          <div style={{ flex: 1, minHeight: 0 }}>
            <ProofCanvas emptyMessage={isLoading || !hasScanned ? 'Loading proof…' : 'Choose a claim to start a proof.'} />
          </div>
        </section>

        <section className="pe-detail">
          <DetailPanel
            definitions={globalContext.definitions}
            theorems={globalContext.theorems}
          />
        </section>

        <button
          className="pe-stub detail"
          onClick={() => setDetailOverlayOpen(!detailOverlayOpen)}
          title="Details and library"
          aria-label="Details and library panel"
          aria-expanded={isDetailOpen}
        >
          <svg width="14" height="14" viewBox="0 0 14 14" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round">
            <path d="M9 3L6 7l3 4" />
          </svg>
        </button>
      </div>

      {aiPanelOpen && (
        <Dialog title="AI hints" onClose={() => setAiPanelOpen(false)}>
          <AISettingsPanel />
        </Dialog>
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
