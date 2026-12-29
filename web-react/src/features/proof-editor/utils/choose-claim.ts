import type { ScanFileResponse } from "@pie/protocol";

/**
 * The claim to prove after a scan of the source: the current one while it is still there, else the
 * example's preferred one, else the first open claim, else the first proved theorem.
 */
export function chooseClaim(
  { claims, theorems }: Pick<ScanFileResponse, "claims" | "theorems">,
  current: string | null,
  preferred: string | null | undefined,
): string | null {
  const names = [...claims, ...theorems].map((entry) => entry.name);
  if (current && names.includes(current)) return current;
  if (preferred && names.includes(preferred)) return preferred;
  return names[0] ?? null;
}
