import { useProofStore, useUIStore } from '../../store';
import {
  getTacticsByCategory,
  CATEGORY_NAMES,
  type TacticInfo,
  type TacticCategory,
} from '../../data/tactics';
import { applyTacticToGoal, targetGoalId } from '../../utils/apply-to-goal';
import { acceptsTactic } from '../../utils/goal-status';

export function TacticPalette() {
  const tacticsByCategory = getTacticsByCategory();
  const hasOpenGoal = useProofStore((s) =>
    s.nodes.some((n) => n.type === 'goal' && acceptsTactic(n.data.status)),
  );

  return (
    <>
      <div className="pe-panel-head">
        <h3>Tactics</h3>
      </div>

      <div className="pe-tactics-body">
        <p className="pe-note">Drag onto a goal, or click to apply to the selected or current goal.</p>
        {(Object.keys(tacticsByCategory) as TacticCategory[]).map((category) => (
          <div key={category} className="pe-t-cat">
            <h4>{CATEGORY_NAMES[category]}</h4>
            {tacticsByCategory[category].map((tactic) => (
              <PaletteTactic key={tactic.type} tactic={tactic} isUsable={hasOpenGoal} />
            ))}
          </div>
        ))}
      </div>
    </>
  );
}

function PaletteTactic({ tactic, isUsable }: { tactic: TacticInfo; isUsable: boolean }) {
  const setDragging = useUIStore((s) => s.setDragging);

  const handleDragStart = (e: React.DragEvent) => {
    e.dataTransfer.setData('application/tactic-type', tactic.type);
    e.dataTransfer.effectAllowed = 'copy';
    setDragging(true);
  };

  const handleClick = () => {
    const goalId = targetGoalId();
    if (goalId) applyTacticToGoal(goalId, tactic.type);
  };

  return (
    <button
      type="button"
      draggable
      onDragStart={handleDragStart}
      onDragEnd={() => setDragging(false)}
      onClick={handleClick}
      aria-disabled={!isUsable}
      title={tactic.description}
      className="pe-t-item"
    >
      {tactic.displayName}
    </button>
  );
}
