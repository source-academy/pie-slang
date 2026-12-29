import { describe, it, expect } from "vitest";
import { chooseClaim } from "../choose-claim";

const scan = {
  claims: [{ name: "open1", type: "Nat", kind: "claim" as const }, { name: "open2", type: "Nat", kind: "claim" as const }],
  theorems: [{ name: "done", type: "Nat", kind: "theorem" as const }],
};

describe("chooseClaim", () => {
  it("keeps the current claim while it is in the source", () => {
    expect(chooseClaim(scan, "done", "open2")).toBe("done");
  });

  it("falls back to the preferred claim of the example", () => {
    expect(chooseClaim(scan, "gone", "open2")).toBe("open2");
    expect(chooseClaim(scan, null, "done")).toBe("done");
  });

  it("then takes the first open claim", () => {
    expect(chooseClaim(scan, null, "gone")).toBe("open1");
  });

  it("then the first theorem, and nothing for a source without claims", () => {
    expect(chooseClaim({ claims: [], theorems: scan.theorems }, null, undefined)).toBe("done");
    expect(chooseClaim({ claims: [], theorems: [] }, "gone", "gone")).toBeNull();
  });
});
