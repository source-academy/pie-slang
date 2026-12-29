import { memo } from 'react';
import { Handle, Position, type NodeProps } from '@xyflow/react';
import { cn } from '@/shared/lib/utils';
import type { LemmaNode as LemmaNodeType } from '../../store/types';

const SOURCE_TAGS: Record<LemmaNodeType['data']['source'], string> = {
  definition: 'def',
  claim: 'claim',
  proven: 'thm',
};

/** A theorem or definition on the canvas. Connected to a goal, in either direction, it proves the goal. */
export const LemmaNode = memo(function LemmaNode({ data, selected }: NodeProps<LemmaNodeType>) {
  return (
    <div className={cn('pe-lemma', selected && 'selected')}>
      <Handle type="target" position={Position.Top} id="lemma-input" className="pe-handle" />
      <div className="pe-lemma-head">
        <span className="pe-kindtag">{SOURCE_TAGS[data.source]}</span>
        <span className="name" title={data.name}>{data.name}</span>
      </div>
      <div className="type">{data.type}</div>
      <Handle type="source" position={Position.Bottom} id="lemma-output" className="pe-handle" />
    </div>
  );
});

LemmaNode.displayName = 'LemmaNode';
