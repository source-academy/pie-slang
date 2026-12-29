import { describe, it, expect } from "vitest";
import { Parser, schemeParse } from "@pie/parser/parser";
import { diagnosticsWorkerAPI, TACTIC_NAMES } from "../diagnostics";

const { checkSource, getCompletions } = diagnosticsWorkerAPI;

describe("checkSource", () => {
  it("reports nothing for a valid source", async () => {
    expect(await checkSource("(claim one Nat)\n(define one 1)")).toEqual({
      diagnostics: [],
      parseSuccessful: true,
      typeCheckSuccessful: true,
    });
  });

  it("marks an unbalanced parenthesis", async () => {
    const result = await checkSource("(claim one Nat))\n");
    expect(result.parseSuccessful).toBe(false);
    expect(result.diagnostics).toEqual([
      {
        severity: "error",
        source: "parser",
        message: "Unexpected ')'",
        range: { startLine: 1, startColumn: 16, endLine: 1, endColumn: 17 },
      },
    ]);
  });

  it("marks the end of an unfinished form", async () => {
    const { diagnostics } = await checkSource("(claim one Nat)\n(define one");
    expect(diagnostics[0]).toMatchObject({ message: "Unexpected EOF", range: { startLine: 2 } });
  });

  it("marks the declaration with a type error and still checks the later ones", async () => {
    const { diagnostics, typeCheckSuccessful } = await checkSource(
      "(claim a Nat)\n(claim b Atom)\n(define a (car 0))\n(define b 0)",
    );
    expect(typeCheckSuccessful).toBe(false);
    expect(diagnostics.map((d) => d.source)).toEqual(["typechecker", "typechecker"]);
    expect(diagnostics.map((d) => d.range)).toEqual([
      { startLine: 3, startColumn: 1, endLine: 3, endColumn: 19 },
      { startLine: 4, startColumn: 1, endLine: 4, endColumn: 13 },
    ]);
  });

  it("marks a form with too few arguments", async () => {
    const { diagnostics } = await checkSource("(claim a Nat)\n(claim b)\n(define a 0)");
    expect(diagnostics).toEqual([expect.objectContaining({
      message: "Missing argument",
      range: { startLine: 2, startColumn: 1, endLine: 2, endColumn: 10 },
    })]);
  });

  it("reports a failing tactic proof", async () => {
    const { diagnostics } = await checkSource("(claim a Nat)\n(define-tactically a\n  ((intro n)))");
    expect(diagnostics).toHaveLength(1);
    expect(diagnostics[0].message).toContain("Cannot introduce a variable for non-function type: Nat");
    expect(diagnostics[0].range.startLine).toBe(2);
  });
});

describe("getCompletions", () => {
  it("completes claims of the source by the prefix at the cursor", async () => {
    const items = await getCompletions("(claim plus-zero Nat)\n(plus", 2, 6);
    expect(items.map((item) => item.label)).toEqual(["plus-zero"]);
  });

  it("offers tactics under the names a script uses", async () => {
    const labels = (await getCompletions("", 1, 1)).map((item) => item.label);
    expect(labels).toEqual(expect.arrayContaining(["split-Pair", "go-Left", "go-Right", "rewrite"]));
  });

  it.each(TACTIC_NAMES.map(({ label, insertText = label }) => [label, insertText]))(
    "inserts a tactic the parser accepts: %s",
    (_label, insertText) => {
      // An editor snippet writes its placeholders as ${1:name}.
      const inserted = insertText.replace(/\$\{\d+:tactic\d*\}/g, "(intro x)").replace(/\$\{\d+:([^}]+)\}/g, "$1");
      expect(() => Parser.parseToTactics(schemeParse(inserted)[0])).not.toThrow();
    },
  );
});
