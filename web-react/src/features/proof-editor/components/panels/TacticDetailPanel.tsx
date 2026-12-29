import { useState, useEffect } from 'react';
import { useProofStore, useUIStore } from '../../store';
import type { TacticNode, TacticParameters } from '../../store/types';
import { cn } from '@/shared/lib/utils';
import { TACTIC_REQUIREMENTS } from '@pie/protocol';
import { TACTICS } from '../../data/tactics';
import { applyTactic as triggerApplyTactic } from '../../utils/tactic-callback';

/**
 * TacticDetailPanel Component
 *
 * Shows detailed information and configuration for the selected tactic node.
 * Displayed in the side panel when a tactic is selected.
 */
export function TacticDetailPanel() {
  const selectedNodeId = useUIStore((s) => s.selectedNodeId);
  const nodes = useProofStore((s) => s.nodes);
  const edges = useProofStore((s) => s.edges);
  const selectNode = useUIStore((s) => s.selectNode);

  // Find the selected tactic node
  const selectedNode = nodes.find(
    (n): n is TacticNode => n.id === selectedNodeId && n.type === 'tactic'
  );

  if (!selectedNode) {
    return null;
  }

  const { data } = selectedNode;
  const tacticInfo = TACTICS.find((t) => t.type === data.tacticType);

  // Find connected context variable (for elimination tactics)
  const connectedContextEdge = edges.find(
    (e) => e.target === selectedNode.id && e.data?.kind === 'context-to-tactic'
  );

  return (
    <div className="bg-white">
      {/* Header */}
      <div className="flex items-center justify-between border-b p-4">
        <h2 className="font-semibold">Tactic Details</h2>
        <button
          onClick={() => selectNode(null)}
          className="rounded p-1 text-gray-400 hover:bg-gray-100 hover:text-gray-600"
        >
          <svg className="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>

      {/* Tactic Type */}
      <div className="border-b p-4">
        <div className="mb-2 text-xs font-medium text-gray-500">Tactic</div>
        <div className="flex items-center gap-2">
          <span className={cn(
            'rounded px-2 py-1 font-mono text-sm font-semibold',
            data.status === 'error' ? 'bg-red-400 text-white' :
            data.status === 'applied' ? 'bg-green-500 text-white' :
            data.status === 'incomplete' ? 'bg-amber-400 text-white' :
            'bg-tactic text-white'
          )}>
            {data.displayName}
          </span>
          {data.status === 'incomplete' && (
            <span className="rounded bg-yellow-100 px-2 py-0.5 text-xs text-yellow-700">
              needs config
            </span>
          )}
          {data.status === 'applied' && (
            <span className="rounded bg-green-100 px-2 py-0.5 text-xs text-green-700">
              applied
            </span>
          )}
        </div>
        {tacticInfo && (
          <p className="mt-2 text-sm text-gray-600">{tacticInfo.description}</p>
        )}
      </div>

      {/* Configuration Form */}
      <TacticConfigForm
        node={selectedNode}
        connectedContextVarId={connectedContextEdge?.data?.contextVarId}
      />

      {/* Validation Status */}
      {data.status === 'error' && data.errorMessage && (
        <div className="border-t p-4">
          <div className="mb-1 text-xs font-medium text-red-500">Error</div>
          <div className="rounded bg-red-50 p-2 text-sm text-red-600">
            {data.errorMessage}
          </div>
        </div>
      )}
    </div>
  );
}

/**
 * Stores new parameters on the tactic node and, once it is connected to a goal,
 * applies it. A rejected tactic can then be corrected here.
 */
function setTacticParameters(node: TacticNode, changes: TacticParameters, displayName: string) {
  const { tacticType, connectedGoalId } = node.data;
  const parameters = { ...node.data.parameters, ...changes };
  useProofStore.getState().updateNode(node.id, { parameters, displayName, status: 'ready' });
  if (connectedGoalId) {
    void triggerApplyTactic(connectedGoalId, tacticType, parameters, node.id);
  }
}

/**
 * Configuration form based on tactic type
 */
function TacticConfigForm({
  node,
  connectedContextVarId,
}: {
  node: TacticNode;
  connectedContextVarId?: string;
}) {
  const { tacticType } = node.data;
  const requirement = TACTIC_REQUIREMENTS[tacticType];

  if (tacticType === 'intro') return <IntroConfig node={node} />;
  if (requirement.variableName) {
    return <ElimConfig node={node} connectedContextVarId={connectedContextVarId} />;
  }
  if (requirement.expression) {
    return (
      <>
        {tacticType === 'apply' && <LemmaSelect node={node} />}
        <ExpressionConfig node={node} />
      </>
    );
  }
  return (
    <div className="p-4">
      <p className="text-sm text-gray-500 italic">No configuration needed</p>
    </div>
  );
}

/**
 * Intro tactic configuration - variable name input
 */
function IntroConfig({ node }: { node: TacticNode }) {
  const [variableName, setVariableName] = useState(node.data.parameters.variableName || '');
  // The worker has already used the parameters of an applied tactic.
  const isApplied = node.data.status === 'applied';

  useEffect(() => {
    setVariableName(node.data.parameters.variableName || '');
  }, [node.id, node.data.parameters.variableName]);

  const handleSave = () => {
    const name = variableName.trim();
    if (name) setTacticParameters(node, { variableName: name }, `intro ${name}`);
  };

  return (
    <div className="p-4">
      <div className="mb-2 text-xs font-medium text-gray-500">Variable Name</div>
      <div className="flex gap-2">
        <input
          type="text"
          value={variableName}
          onChange={(e) => setVariableName(e.target.value)}
          onKeyDown={(e) => e.key === 'Enter' && handleSave()}
          placeholder="e.g., n, x, xs"
          readOnly={isApplied}
          className="flex-1 rounded border px-2 py-1 font-mono text-sm focus:border-blue-400 focus:outline-none"
        />
        {!isApplied && (
          <button
            onClick={handleSave}
            disabled={!variableName.trim()}
            className="rounded bg-blue-500 px-3 py-1 text-sm text-white hover:bg-blue-600 disabled:bg-gray-300"
          >
            {node.data.connectedGoalId ? 'Apply' : 'Set'}
          </button>
        )}
      </div>
    </div>
  );
}

/**
 * Expression input, for every tactic that takes one
 */
function ExpressionConfig({ node }: { node: TacticNode }) {
  const [expression, setExpression] = useState(node.data.parameters.expression || '');
  const isApplied = node.data.status === 'applied';

  useEffect(() => {
    setExpression(node.data.parameters.expression || '');
  }, [node.id, node.data.parameters.expression]);

  const handleSave = () => {
    if (expression.trim()) {
      setTacticParameters(node, { expression: expression.trim() }, node.data.tacticType);
    }
  };

  return (
    <div className="p-4">
      <div className="mb-2 text-xs font-medium text-gray-500">Expression</div>
      <textarea
        value={expression}
        onChange={(e) => setExpression(e.target.value)}
        placeholder="Enter a Pie expression..."
        readOnly={isApplied}
        className="w-full rounded border px-2 py-1 font-mono text-sm focus:border-blue-400 focus:outline-none"
        rows={3}
      />
      {!isApplied && (
        <button
          onClick={handleSave}
          disabled={!expression.trim()}
          className="mt-2 rounded bg-blue-500 px-3 py-1 text-sm text-white hover:bg-blue-600 disabled:bg-gray-300"
        >
          {node.data.connectedGoalId ? 'Apply' : 'Set Expression'}
        </button>
      )}
    </div>
  );
}

/**
 * Elimination tactic configuration - shows connected context variable (read-only)
 */
function ElimConfig({
  node,
  connectedContextVarId,
}: {
  node: TacticNode;
  connectedContextVarId?: string;
}) {
  const tacticName = node.data.tacticType.replace('elim', '');

  return (
    <div className="p-4">
      <div className="mb-2 text-xs font-medium text-gray-500">Target Variable</div>
      {connectedContextVarId ? (
        <div className="flex items-center gap-2">
          <span className="rounded bg-purple-100 px-2 py-1 font-mono text-sm text-purple-700">
            {node.data.parameters.variableName || connectedContextVarId}
          </span>
          <span className="text-xs text-gray-500">connected via edge</span>
        </div>
      ) : (
        <div className="rounded bg-yellow-50 p-2 text-sm text-yellow-700">
          Connect a {tacticName} variable from a goal's context to this tactic's left handle.
        </div>
      )}
    </div>
  );
}

/**
 * Shortcut for the expression of an apply tactic: a lemma on the canvas
 */
function LemmaSelect({ node }: { node: TacticNode }) {
  const nodes = useProofStore((s) => s.nodes);
  const lemmas = nodes.filter((n) => n.type === 'lemma');
  const { expression } = node.data.parameters;

  if (lemmas.length === 0) return null;

  return (
    <div className="px-4 pt-4">
      <div className="mb-2 text-xs font-medium text-gray-500">Apply Lemma</div>
      <select
        value={lemmas.some((lemma) => lemma.data.name === expression) ? expression : ''}
        onChange={(e) => setTacticParameters(node, { expression: e.target.value }, 'apply')}
        disabled={node.data.status === 'applied'}
        className="w-full rounded border px-2 py-1 text-sm focus:border-blue-400 focus:outline-none"
      >
        <option value="" disabled>Select a lemma...</option>
        {lemmas.map((lemma) => (
          <option key={lemma.id} value={lemma.data.name}>
            {lemma.data.name}: {lemma.data.type}
          </option>
        ))}
      </select>
    </div>
  );
}
