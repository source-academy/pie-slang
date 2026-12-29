import { create } from "zustand";
import type { GlobalEntry } from "@pie/protocol";

export interface GlobalContext {
  definitions: GlobalEntry[];
  theorems: GlobalEntry[];
}

export interface MetadataStore {
  /** Everything the source defines, including what comes after the claim under proof. */
  globalContext: GlobalContext;
  setGlobalContext: (context: GlobalContext) => void;
}

/** What the last scan of the source found, for the Library. */
export const useMetadataStore = create<MetadataStore>()((set) => ({
  globalContext: { definitions: [], theorems: [] },
  setGlobalContext: (context) => set({ globalContext: context }),
}));
