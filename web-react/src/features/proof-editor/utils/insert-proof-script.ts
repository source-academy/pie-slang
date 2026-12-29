import { findDeclaration } from './source-forms';

/**
 * The source with the proof script right after its claim, in place of any
 * proof the claim already had. Without the claim, the script goes at the end.
 */
export function insertProofScript(source: string, claimName: string, script: string): string {
  let rest = source;
  let old = findDeclaration(rest, claimName, ['define-tactically']);
  while (old) {
    rest = rest.slice(0, old.start).trimEnd() + rest.slice(old.end);
    old = findDeclaration(rest, claimName, ['define-tactically']);
  }

  const claim = findDeclaration(rest, claimName, ['claim']);
  if (!claim) return `${rest.trimEnd()}\n\n${script}\n`;
  return `${rest.slice(0, claim.end)}\n\n${script}${rest.slice(claim.end)}`;
}
