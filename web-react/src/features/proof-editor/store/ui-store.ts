import { create } from 'zustand';
import type { TacticType } from '@pie/protocol';

/** A tactic chosen for a goal that still needs an argument. */
export interface PendingTactic {
  goalId: string;
  tacticType: TacticType;
  /** What the argument starts as. */
  argument?: string;
}

export interface UIStore {
  selectedNodeId: string | null;
  selectNode: (id: string | null) => void;
  pendingTactic: PendingTactic | null;
  setPendingTactic: (pending: PendingTactic | null) => void;
  /** Whether a tactic or theorem is being dragged, so goals can show if they take it. */
  isDragging: boolean;
  setDragging: (isDragging: boolean) => void;
}

/** UI state that is separate from the proof. */
export const useUIStore = create<UIStore>()((set) => ({
  selectedNodeId: null,
  selectNode: (id) => set({ selectedNodeId: id }),
  pendingTactic: null,
  setPendingTactic: (pendingTactic) => set({ pendingTactic }),
  isDragging: false,
  setDragging: (isDragging) => set({ isDragging }),
}));
