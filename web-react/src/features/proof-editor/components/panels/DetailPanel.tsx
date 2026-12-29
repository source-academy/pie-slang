import { useEffect, useState } from 'react';
import type { GlobalEntry } from '@pie/protocol';
import { useProofStore, useUIStore } from '../../store';
import { DefinitionsPanel } from './DefinitionsPanel';
import { GoalDetailPanel } from './GoalDetailPanel';
import { TacticDetailPanel } from './TacticDetailPanel';

interface DetailPanelProps {
  definitions: GlobalEntry[];
  theorems: GlobalEntry[];
}

type Tab = 'details' | 'library';

const TAB_LABELS: Record<Tab, string> = {
  details: 'Details',
  library: 'Library',
};

/**
 * Right-hand rail. "Details" follows the selected node; "Library" lists the
 * source's definitions and theorems, which can be dragged onto the canvas.
 */
export function DetailPanel({ definitions, theorems }: DetailPanelProps) {
  const [activeTab, setActiveTab] = useState<Tab>('library');
  const selectedNodeId = useUIStore((s) => s.selectedNodeId);
  const nodes = useProofStore((s) => s.nodes);
  const selectedNode = nodes.find((n) => n.id === selectedNodeId);

  // Selecting a node is a request to see it.
  useEffect(() => {
    if (selectedNodeId) setActiveTab('details');
  }, [selectedNodeId]);

  return (
    <>
      <div className="pe-detail-tabs">
        {(Object.keys(TAB_LABELS) as Tab[]).map((tab) => (
          <button
            key={tab}
            aria-pressed={activeTab === tab}
            className={`pe-detail-tab${activeTab === tab ? ' active' : ''}`}
            onClick={() => setActiveTab(tab)}
          >
            {TAB_LABELS[tab]}
            {tab === 'library' && definitions.length + theorems.length > 0 && (
              <span className="count">
                {definitions.length + theorems.length}
              </span>
            )}
          </button>
        ))}
      </div>

      <div className="pe-detail-body">
        {activeTab === 'details' && (
          selectedNode?.type === 'goal' ? (
            <GoalDetailPanel />
          ) : selectedNode?.type === 'tactic' ? (
            <TacticDetailPanel />
          ) : (
            <p className="pe-d-section pe-note">
              {selectedNode?.type === 'lemma'
                ? 'Connect this theorem to a goal to use it.'
                : 'Click a goal or tactic on the canvas to see its details and hints.'}
            </p>
          )
        )}
        {activeTab === 'library' && (
          <DefinitionsPanel definitions={definitions} theorems={theorems} />
        )}
      </div>
    </>
  );
}
