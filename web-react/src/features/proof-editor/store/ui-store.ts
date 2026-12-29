import { create } from 'zustand';

export interface UIStore {
  selectedNodeId: string | null;
  selectNode: (id: string | null) => void;
}

/** UI state that is separate from the proof. */
export const useUIStore = create<UIStore>()((set) => ({
  selectedNodeId: null,
  selectNode: (id) => set({ selectedNodeId: id }),
}));
