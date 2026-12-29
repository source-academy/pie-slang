import { describe, it, expect } from "vitest";
import { evaluatePie } from "@pie/main";
import { Claim, pieDeclarationParser, schemeParse } from "@pie/parser/parser";
import { EXAMPLES } from "../examples";
import { withPrelude } from "../prelude";

describe.each(EXAMPLES)("example $id", ({ sourceCode, defaultClaim }) => {
  it("type checks", () => {
    expect(() => evaluatePie(withPrelude(sourceCode))).not.toThrow();
  });

  it("declares its default claim", () => {
    const claims = schemeParse(sourceCode)
      .map((form) => pieDeclarationParser.parseDeclaration(form))
      .filter((declaration) => declaration instanceof Claim)
      .map((claim) => claim.name);
    expect(claims).toContain(defaultClaim);
  });
});
