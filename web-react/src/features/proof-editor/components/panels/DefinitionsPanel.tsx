import { useState } from 'react';
import type { GlobalEntry } from '@pie/protocol';
import { useUIStore } from '../../store';
import { applyTheoremToGoal, targetGoalId } from '../../utils/apply-to-goal';

interface DefinitionsPanelProps {
  definitions: GlobalEntry[];
  theorems: GlobalEntry[];
}

/** The library: what the source proves, to drag onto a goal, and what it defines. */
export function DefinitionsPanel({ definitions, theorems }: DefinitionsPanelProps) {
  const [openItem, setOpenItem] = useState<string | null>(null);
  const toggle = (name: string) => setOpenItem(openItem === name ? null : name);

  if (definitions.length === 0 && theorems.length === 0) {
    return <p className="pe-d-section pe-note">This source has no definitions or proved theorems yet.</p>;
  }

  return (
    <>
      {theorems.length > 0 && (
        <section className="pe-d-section">
          <h4>Theorems</h4>
          <p className="pe-note">Drag onto a goal to use it.</p>
          {theorems.map((entry) => (
            <LibraryItem
              key={entry.name}
              entry={entry}
              isTheorem
              isOpen={openItem === entry.name}
              onToggle={() => toggle(entry.name)}
            />
          ))}
        </section>
      )}
      {definitions.length > 0 && (
        <section className="pe-d-section">
          <h4>Definitions</h4>
          {definitions.map((entry) => (
            <LibraryItem
              key={entry.name}
              entry={entry}
              isOpen={openItem === entry.name}
              onToggle={() => toggle(entry.name)}
            />
          ))}
        </section>
      )}
    </>
  );
}

function LibraryItem({
  entry,
  isTheorem = false,
  isOpen,
  onToggle,
}: {
  entry: GlobalEntry;
  isTheorem?: boolean;
  isOpen: boolean;
  onToggle: () => void;
}) {
  const setDragging = useUIStore((s) => s.setDragging);

  const handleDragStart = (e: React.DragEvent) => {
    e.dataTransfer.setData('application/theorem-name', entry.name);
    e.dataTransfer.setData('application/theorem-type', entry.type);
    e.dataTransfer.effectAllowed = 'copy';
    setDragging(true);
  };

  const applyToGoal = () => {
    const goalId = targetGoalId();
    if (goalId) applyTheoremToGoal(goalId, entry.name, entry.type);
  };

  return (
    <div className="pe-lib-item">
      <button
        type="button"
        className={`pe-lib-name${isTheorem ? ' draggable' : ''}`}
        draggable={isTheorem}
        onDragStart={isTheorem ? handleDragStart : undefined}
        onDragEnd={() => setDragging(false)}
        onClick={onToggle}
        aria-expanded={isOpen}
        title={`${entry.name} : ${entry.type}`}
      >
        <span className="pe-kindtag">{isTheorem ? 'thm' : 'def'}</span>
        <span className="name">{entry.name}</span>
      </button>
      {isOpen && (
        <div className="pe-lib-body">
          <div className="pe-big-type">{entry.type}</div>
          {isTheorem && (
            <button type="button" className="pe-btn" onClick={applyToGoal}>Use on the current goal</button>
          )}
        </div>
      )}
    </div>
  );
}
