import { create } from 'zustand';
import { subscribeWithSelector } from 'zustand/middleware';
import { getExampleById } from '../data/examples';

// ============================================
// Example Store Types
// ============================================

export interface ExampleState {
  selectedExample: string;
  exampleSource: string | undefined;
  exampleClaim: string | undefined;
}

export interface ExampleActions {
  selectExample: (exampleId: string) => void;
  clearExample: () => void;
  setExampleSource: (source: string) => void;
  setExampleClaim: (claim: string) => void;
}

export type ExampleStore = ExampleState & ExampleActions;

/** What the editor holds before the user picks an example or types. */
export const SAMPLE_SOURCE = `; Define addition function
(claim + (-> Nat Nat Nat))
(define +
  (lambda (n m)
    (rec-Nat n
      m
      (lambda (n-1 +n-1)
        (add1 +n-1)))))

; Prove that n = n for all Nat
(claim reflexivity
  (Pi ((n Nat))
    (= Nat n n)))
`;

// The sample is real state, not a display fallback: a finished proof is
// written back into this source, which must then be what the editor shows.
const initialState: ExampleState = {
  selectedExample: '',
  exampleSource: SAMPLE_SOURCE,
  exampleClaim: 'reflexivity',
};

/**
 * Example Store
 *
 * Manages example selection state for the proof editor.
 * When an example is selected, its source code and default claim
 * are loaded and made available to the SourceCodePanel.
 */
export const useExampleStore = create<ExampleStore>()(
  subscribeWithSelector((set) => ({
    ...initialState,

    /**
     * Select an example by ID.
     * Loads the example's source code and default claim.
     */
    selectExample: (exampleId: string) => {
      if (!exampleId) {
        set(initialState);
        return;
      }

      const example = getExampleById(exampleId);
      if (example) {
        set({
          selectedExample: exampleId,
          exampleSource: example.sourceCode,
          exampleClaim: example.defaultClaim,
        });
      }
    },

    /**
     * Clear the selected example.
     */
    clearExample: () => {
      set(initialState);
    },

    setExampleSource: (source: string) => {
      set({ exampleSource: source });
    },

    setExampleClaim: (claim: string) => {
      set({ exampleClaim: claim });
    },
  }))
);

// Convenience selectors
export const useSelectedExample = () => useExampleStore((s) => s.selectedExample);
export const useExampleSource = () => useExampleStore((s) => s.exampleSource);
export const useExampleClaim = () => useExampleStore((s) => s.exampleClaim);
