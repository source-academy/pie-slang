import { useEffect, useState } from 'react';
import { useProofStore, useUIStore } from '../../store';
import type { TacticNode, TacticNodeStatus, TacticParameters } from '../../store/types';
import { TACTIC_REQUIREMENTS } from '@pie/protocol';
import { getTactic } from '../../data/tactics';
import { applyTactic as triggerApplyTactic } from '../../utils/tactic-callback';
import { TacticErrorText } from '../TacticErrorText';

const STATUS_LABELS: Record<TacticNodeStatus, string> = {
  incomplete: 'needs an argument',
  ready: 'not applied',
  applied: 'applied',
  error: 'failed',
};

/** Details of the selected tactic, and a form for its argument until it is applied. */
export function TacticDetailPanel() {
  const selectedNodeId = useUIStore((s) => s.selectedNodeId);
  const node = useProofStore((s) =>
    s.nodes.find((n): n is TacticNode => n.id === selectedNodeId && n.type === 'tactic'),
  );
  if (!node) return null;

  const { data } = node;
  return (
    <>
      <section className="pe-d-section">
        <h4>
          Tactic
          <span className={`pe-badge is-${data.status}`}>{STATUS_LABELS[data.status]}</span>
        </h4>
        <div className="pe-big-type">{data.displayName}</div>
        <p className="pe-note">{getTactic(data.tacticType).description}.</p>
      </section>

      <TacticArguments key={node.id} node={node} />

      {data.status === 'error' && (data.errorDetail || data.errorMessage) && (
        <section className="pe-d-section pe-tactic-error">
          <h4>Error</h4>
          <TacticErrorText error={data.errorDetail ?? { kind: 'generic', message: data.errorMessage! }} />
        </section>
      )}
    </>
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

function TacticArguments({ node }: { node: TacticNode }) {
  const { tacticType, parameters, status } = node.data;
  const requirement = TACTIC_REQUIREMENTS[tacticType];
  const { argument, displayName } = getTactic(tacticType);

  // The worker has already used the parameters of an applied tactic.
  if (status === 'applied') {
    const rows = [
      ['Variable', parameters.variableName],
      [argument?.label ?? 'Expression', parameters.expression],
    ].filter(([, value]) => value);
    if (rows.length === 0) return null;
    return (
      <section className="pe-d-section">
        <dl className="pe-args">
          {rows.map(([label, value]) => (
            <div key={label}>
              <dt>{label}</dt>
              <dd>{value}</dd>
            </div>
          ))}
        </dl>
      </section>
    );
  }

  if (requirement.variableName) {
    return (
      <section className="pe-d-section">
        <h4>Variable</h4>
        {parameters.variableName
          ? <div className="pe-big-type">{parameters.variableName}</div>
          : <p className="pe-note">Connect a hypothesis of a goal to the left side of this tactic.</p>}
      </section>
    );
  }

  if (tacticType === 'intro') {
    return (
      <ArgumentForm
        node={node}
        label="Variable name"
        placeholder="n"
        value={parameters.variableName}
        onSubmit={(variableName) => setTacticParameters(node, { variableName }, `${displayName} ${variableName}`)}
      />
    );
  }

  if (requirement.expression) {
    return (
      <>
        {tacticType === 'apply' && <LemmaSelect node={node} />}
        <ArgumentForm
          node={node}
          label={argument!.label}
          placeholder={argument!.placeholder}
          value={parameters.expression}
          onSubmit={(expression) => setTacticParameters(node, { expression }, displayName)}
        />
      </>
    );
  }
  return null;
}

function ArgumentForm({
  node,
  label,
  placeholder,
  value = '',
  onSubmit,
}: {
  node: TacticNode;
  label: string;
  placeholder: string;
  value?: string;
  onSubmit: (value: string) => void;
}) {
  const [input, setInput] = useState(value);
  // The argument can also change on the canvas.
  useEffect(() => setInput(value), [value]);

  return (
    <form
      className="pe-d-section pe-field"
      onSubmit={(e) => {
        e.preventDefault();
        if (input.trim()) onSubmit(input.trim());
      }}
    >
      <label htmlFor="tactic-argument">{label}</label>
      <input
        id="tactic-argument"
        className="pe-input"
        value={input}
        onChange={(e) => setInput(e.target.value)}
        placeholder={placeholder}
        autoComplete="off"
        spellCheck={false}
      />
      <div className="pe-form-actions">
        <button type="submit" className="pe-btn primary" disabled={!input.trim()}>
          {node.data.connectedGoalId ? 'Apply' : 'Set'}
        </button>
      </div>
    </form>
  );
}

/** Shortcut for the expression of an apply tactic: a theorem on the canvas. */
function LemmaSelect({ node }: { node: TacticNode }) {
  const nodes = useProofStore((s) => s.nodes);
  const lemmas = nodes.filter((n) => n.type === 'lemma');
  const { expression } = node.data.parameters;

  if (lemmas.length === 0) return null;

  return (
    <div className="pe-d-section pe-field">
      <label htmlFor="tactic-lemma">Theorem</label>
      <select
        id="tactic-lemma"
        className="pe-select mono"
        value={lemmas.some((lemma) => lemma.data.name === expression) ? expression : ''}
        onChange={(e) => setTacticParameters(node, { expression: e.target.value }, 'apply')}
      >
        <option value="" disabled>Choose a theorem…</option>
        {lemmas.map((lemma) => (
          <option key={lemma.id} value={lemma.data.name}>
            {lemma.data.name} : {lemma.data.type}
          </option>
        ))}
      </select>
    </div>
  );
}
