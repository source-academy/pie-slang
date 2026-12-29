import type { GlobalEntry } from "@pie/protocol";

interface ProofPickerProps {
  claims: GlobalEntry[];
  theorems: GlobalEntry[];
  selectedClaim: string | null;
  onSelect: (claimName: string) => void;
  disabled?: boolean;
}

/**
 * Chooses which claim of the source to prove. Claims still open come first;
 * proved theorems stay selectable so a finished proof can be replayed.
 */
export function ProofPicker({
  claims,
  theorems,
  selectedClaim,
  onSelect,
  disabled,
}: ProofPickerProps) {
  const isEmpty = claims.length === 0 && theorems.length === 0;

  return (
    <select
      id="proof-select"
      className="pe-select pe-claim-select"
      value={isEmpty ? "" : (selectedClaim ?? "")}
      onChange={(e) => onSelect(e.target.value)}
      disabled={disabled || isEmpty}
    >
      <option value="" disabled>
        {isEmpty ? "No claims in the source" : "Select a claim…"}
      </option>

      {claims.length > 0 && (
        <optgroup label={`To prove (${claims.length})`}>
          {claims.map((claim) => (
            <option key={claim.name} value={claim.name}>
              {claim.name}{claim.hasTodo ? " (has TODO)" : ""}
            </option>
          ))}
        </optgroup>
      )}

      {theorems.length > 0 && (
        <optgroup label={`Proved (${theorems.length})`}>
          {theorems.map((theorem) => (
            <option key={theorem.name} value={theorem.name}>
              ✓ {theorem.name}
            </option>
          ))}
        </optgroup>
      )}
    </select>
  );
}
