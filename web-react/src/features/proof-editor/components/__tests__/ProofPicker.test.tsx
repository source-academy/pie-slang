import { afterEach, beforeEach, describe, it, expect, vi } from "vitest";
import { act } from "react";
import { createRoot, type Root } from "react-dom/client";
import type { GlobalEntry } from "@pie/protocol";
import { ProofPicker } from "../ProofPicker";

const claims: GlobalEntry[] = [{ name: "open", type: "Nat", kind: "claim" }];
const theorems: GlobalEntry[] = [{ name: "done", type: "Nat", kind: "theorem" }];

describe("ProofPicker", () => {
  let container: HTMLDivElement;
  let root: Root;

  beforeEach(() => {
    (globalThis as Record<string, unknown>).IS_REACT_ACT_ENVIRONMENT = true;
    container = document.createElement("div");
    document.body.append(container);
    root = createRoot(container);
  });

  afterEach(() => {
    act(() => root.unmount());
    container.remove();
  });

  function render(props: Partial<React.ComponentProps<typeof ProofPicker>>) {
    act(() => root.render(
      <ProofPicker claims={[]} theorems={[]} selectedClaim={null} onSelect={() => {}} {...props} />,
    ));
    return container.querySelector("select")!;
  }

  it("groups open claims before proved ones and reports the choice", () => {
    const onSelect = vi.fn();
    const select = render({ claims, theorems, selectedClaim: "open", onSelect });

    expect([...select.querySelectorAll("optgroup")].map((group) => group.label)).toEqual(["To prove (1)", "Proved (1)"]);
    expect(select.value).toBe("open");

    act(() => {
      select.value = "done";
      select.dispatchEvent(new Event("change", { bubbles: true }));
    });
    expect(onSelect).toHaveBeenCalledWith("done");
  });

  it("is disabled when the source has no claims", () => {
    const select = render({});
    expect(select.disabled).toBe(true);
    expect(select.textContent).toBe("No claims in the source");
  });
});
