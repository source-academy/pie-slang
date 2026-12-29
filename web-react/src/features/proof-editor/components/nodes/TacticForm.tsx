import { useState } from 'react';
import type { TacticType } from '@pie/protocol';
import { TACTIC_REQUIREMENTS } from '@pie/protocol';
import { useProofStore, useUIStore } from '../../store';
import type { PendingTactic } from '../../store/ui-store';
import type { ContextEntry } from '../../store/types';
import { getTactic } from '../../data/tactics';
import { applyTactic } from '../../utils/tactic-callback';

/** The start of the types each elimination works on. */
const ELIMINATES: Partial<Record<TacticType, string>> = {
  elimNat: 'Nat',
  elimList: '(List ',
  elimVec: '(Vec ',
  elimEither: '(Either ',
  elimEqual: '(= ',
  elimAbsurd: 'Absurd',
};

interface TacticFormProps {
  pending: PendingTactic;
  /** The hypotheses of the goal. */
  hypotheses: ContextEntry[];
}

/** Asks, inside a goal, for the argument of the tactic chosen for it. */
export function TacticForm({ pending, hypotheses }: TacticFormProps) {
  const { goalId, tacticType } = pending;
  const tactic = getTactic(tacticType);
  const needsVariable = TACTIC_REQUIREMENTS[tacticType].variableName === true;
  const fitting = hypotheses.filter((entry) => entry.type.startsWith(ELIMINATES[tacticType] ?? ''));

  const [value, setValue] = useState(
    pending.argument ?? (needsVariable && fitting.length === 1 ? fitting[0].name : ''),
  );
  const [isApplying, setIsApplying] = useState(false);
  const setPendingTactic = useUIStore((s) => s.setPendingTactic);
  const inputId = `argument-${goalId}`;
  const argument = value.trim();
  const known = needsVariable ? undefined : hypotheses.find((entry) => entry.name === argument);

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!argument || isApplying) return;
    setIsApplying(true);
    await applyTactic(goalId, tacticType, needsVariable ? { variableName: argument } : { expression: argument });
    setIsApplying(false);
    // A rejected argument stays, to be corrected.
    const goal = useProofStore.getState().nodes.find((n) => n.id === goalId);
    const isRejected = goal?.type === 'goal' && goal.data.lastTacticError !== undefined;
    if (!isRejected && useUIStore.getState().pendingTactic === pending) setPendingTactic(null);
  };

  return (
    <form
      className="pe-tactic-form nodrag nokey"
      onSubmit={submit}
      onClick={(e) => e.stopPropagation()}
      onKeyDown={(e) => {
        if (e.key === 'Escape') setPendingTactic(null);
      }}
    >
      <div className="pe-tactic-form-name">{tactic.displayName}</div>
      {needsVariable && hypotheses.length === 0 ? (
        <p className="pe-note">This goal has no hypothesis to eliminate. Try intro first.</p>
      ) : (
        <>
          <label htmlFor={inputId}>{needsVariable ? 'Variable' : tactic.argument?.label}</label>
          {needsVariable ? (
            <select id={inputId} className="pe-select mono" value={value} onChange={(e) => setValue(e.target.value)} autoFocus>
              <option value="" disabled>Choose a hypothesis…</option>
              {[...fitting, ...hypotheses.filter((entry) => !fitting.includes(entry))].map((entry) => (
                <option key={entry.id} value={entry.name}>{entry.name} : {entry.type}</option>
              ))}
            </select>
          ) : (
            <input
              id={inputId}
              className="pe-input"
              value={value}
              onChange={(e) => setValue(e.target.value)}
              placeholder={tactic.argument?.placeholder}
              autoComplete="off"
              spellCheck={false}
              autoFocus
            />
          )}
          {known && <p className="pe-note mono">{known.name} : {known.type}</p>}
        </>
      )}
      <div className="pe-form-actions">
        <button type="submit" className="pe-btn primary" disabled={!argument || isApplying}>Apply</button>
        <button type="button" className="pe-btn" onClick={() => setPendingTactic(null)}>Cancel</button>
      </div>
    </form>
  );
}
