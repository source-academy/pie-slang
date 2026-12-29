import { Value } from "../types/value";
import { Source } from "../types/source";
import { Application } from "../types/source";
import { Core } from "../types/core";
import { Location } from "../utils/locations";
import {
  bindFree,
  bindVal,
  Claim,
  Context,
  contextToEnvironment,
  extendContext,
  SerializableContext,
} from "../utils/context";
import { go, stop, Perhaps, Message } from "../types/utils";
import { alphaEquiv } from "../utils/alpha-eqv";
import { readBack } from "../evaluator/utils";
import { todoQueue } from "../solver/todo-solver";


type What = 'definition'
  | ['binding-site', Core]
  | ['is-type', Core]
  | ['has-type', Core]
  | ['TODO', SerializableContext, Core, Renaming, string?];


// Rebuilds a context from its serialized form. Only free variables, definitions and claims are serialized.
export function deserializeSerializableContext(serializedCtx: SerializableContext): Context {
  let ctx: Context = new Map();

  for (const [name, entry] of serializedCtx) {
    const env = contextToEnvironment(ctx);
    const type = entry[1].valOf(env);

    if (entry[0] === 'free') {
      ctx = bindFree(ctx, name, type);
    } else if (entry[0] === 'def') {
      ctx = bindVal(ctx, name, type, entry[2].valOf(env));
    } else {
      ctx = extendContext(ctx, name, new Claim(type));
    }
  }

  return ctx;
}

export function PieInfoHook(where: Location, what: What): void {
  if (Array.isArray(what) && what[0] === 'TODO') {
    const [, serializedCtx, expectedTypeCore, renaming, name] = what;

    const ctx = deserializeSerializableContext(serializedCtx);
    const expectedTypeValue = expectedTypeCore.valOf(contextToEnvironment(ctx));

    // Queue for processing with real objects
    todoQueue.push({
      location: where,
      context: ctx,
      expectedType: expectedTypeValue,
      renaming: renaming,
      name: name
    });
  }
}

export function SendPieInfo(where: Location, what: What): void {
  if (where.forInfo) {
    PieInfoHook(where, what);
  }
}

// ### Renamings

export type Renaming = Map<string, string>;

// Function to rename a symbol using the Renaming list
export function rename(renames: Renaming, x: string): string {
  const rename = renames.get(x);
  return rename ? rename : x;
}

// The new pair comes last, because an inner binder shadows an outer one of the same name.
export function extendRenaming(renames: Renaming, from: string, to: string): Renaming {
  return new Map([...renames, [from, to]]);
}

// ### Check the form of judgment Γ ⊢ c ≡ c type
export function sameType(ctx: Context, where: Location, given: Value, expected: Value): Perhaps<undefined> {
  const givenE = given.readBackType(ctx);
  const expectedE = expected.readBackType(ctx);
  if (alphaEquiv(givenE, expectedE)) {
    return new go(undefined);
  } else {
    return new stop(
      where,
      new Message([`Expected ${expectedE} but got ${givenE}`])
    );
  }
}

// ### Check the form of judgment Γ ⊢ c : A type
export function convert(ctx: Context, where: Location, type: Value, from: Value, to: Value): Perhaps<undefined> {
  const fromE = readBack(ctx, type, from);
  const toE = readBack(ctx, type, to);
  if (alphaEquiv(fromE, toE)) {
    return new go(undefined);
  } else {
    return new stop(
      where,
      new Message([`The terms ${fromE.prettyPrint()} and ${toE.prettyPrint()} are not the same ${type.readBackType(ctx).prettyPrint()}.`])
    );
  }
}

// ### Claims + defines ###

export function atomOk(a: string): boolean {
  return allOkAtom(a.split(''));
}

function allOkAtom(cs: string[]): boolean {
  if (cs.length === 0) {
    return true;
  } else if (isAlphabetic(cs[0]) || cs[0] === '-') {
    return allOkAtom(cs.slice(1));
  } else {
    return false;
  }
}

function isAlphabetic(char: string): boolean {
  return /^[a-zA-Z]$/.test(char);
}

// Helper to concoct a function application form in source syntax
export function makeApp(a: Source, b: Source, cs: Source[]): Source {
  return new Application(a.location, a, b, cs);
}
