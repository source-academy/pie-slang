import { memo } from 'react';
import { Handle, Position, type NodeProps, type Node } from '@xyflow/react';
import { cn } from '@/shared/lib/utils';
import { Loader2, X } from 'lucide-react';
import type { HintLevel, HintResponse, TacticType } from '@pie/protocol';
import { CATEGORY_NAMES, getTactic, type TacticCategory } from '../../data/tactics';

export interface GhostTacticNodeData {
  kind: 'ghost';
  goalId: string;
  hint: HintResponse;
  isLoading: boolean;
  onAccept: () => void;
  onDismiss: () => void;
  onMoreDetail: () => void;
  [key: string]: unknown;
}

export type GhostTacticNode = Node<GhostTacticNodeData, 'ghost'>;

const LEVEL_NUMBERS: Record<HintLevel, number> = { category: 1, tactic: 2, full: 3 };

/**
 * A hint: a suggested tactic, shown in three steps from its category to its
 * arguments. Accepting it puts the tactic on the canvas.
 */
export const GhostTacticNode = memo(function GhostTacticNode({
  data,
  selected,
}: NodeProps<GhostTacticNode>) {
  const { hint, isLoading, onAccept, onDismiss, onMoreDetail } = data;
  const isModel = hint.source === 'lora' || hint.source === 'deepseek';
  const hasBothModels = hint.source === 'lora' && hint.explanationSource === 'deepseek';
  const sourceLabel = hasBothModels ? 'Tactic LLM & General LLM'
    : hint.source === 'lora' ? 'Tactic LLM'
      : hint.source === 'deepseek' ? 'General LLM' : 'Rule';
  const category = hint.category && (CATEGORY_NAMES[hint.category as TacticCategory] ?? hint.category);
  const args = hint.level === 'full' ? Object.values(hint.parameters ?? {}).join(' ') : '';

  return (
    <div className={cn('pe-hint', selected && 'selected')}>
      <Handle type="target" position={Position.Top} id="ghost-input" className="pe-handle" />

      <div className="pe-hint-head">
        <span className="title">Hint {LEVEL_NUMBERS[hint.level]} of 3</span>
        <span className="pe-kindtag">{sourceLabel}</span>
        {/* A rule's number is a constant, not a measure. */}
        {isModel && hint.confidence > 0 && (
          <span className="confidence" title="How sure the model is">{Math.round(hint.confidence * 100)}%</span>
        )}
        <button type="button" className="pe-node-btn nodrag" aria-label="Dismiss hint" onClick={onDismiss}>
          <X size={14} />
        </button>
      </div>

      <div className="pe-hint-body">
        {hint.level === 'category'
          ? category && <div className="suggestion">{category}</div>
          : hint.tacticType && (
              <div className="suggestion mono">
                {getTactic(hint.tacticType as TacticType).displayName} {args}
              </div>
            )}
        <p>{hint.explanation}</p>
      </div>

      <div className="pe-form-actions">
        {hint.tacticType && (
          <button type="button" className="pe-btn primary nodrag" onClick={onAccept} disabled={isLoading}>Accept</button>
        )}
        {hint.level !== 'full' && (
          <button type="button" className="pe-btn nodrag" onClick={onMoreDetail} disabled={isLoading}>
            {isLoading && <Loader2 size={12} className="animate-spin" />}
            More detail
          </button>
        )}
      </div>
    </div>
  );
});

GhostTacticNode.displayName = 'GhostTacticNode';
