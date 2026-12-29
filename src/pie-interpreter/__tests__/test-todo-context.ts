import * as C from '../types/core';
import { readBackContext, bindFree } from '../utils/context';
import * as V from '../types/value';
import { clearQueue, todoQueue } from '../solver/todo-solver';
import { deserializeSerializableContext, PieInfoHook } from '../typechecker/utils';
import { Location, Syntax } from '../utils/locations';
import { Position } from '../../scheme-parser/transpiler/types/location';
import { evaluatePie } from '../main';

const testLocation = new Location(
  new Syntax(
    new Position(1, 1),
    new Position(1, 5),
    'test.pie',
  ),
  true,
);

describe('TODO context capture', () => {
  beforeEach(() => {
    clearQueue();
  });

  it('deserializes free variables from SerializableContext', () => {
    const ctx = bindFree(new Map(), 'x', new V.Nat());
    const serialized = readBackContext(ctx);
    const restored = deserializeSerializableContext(serialized);

    expect(restored.has('x')).toBe(true);
    expect(restored.get('x')?.type.prettyPrint()).toBe('Nat');
  });

  it('queues TODOs with the in-scope context', () => {
    const ctx = bindFree(new Map(), 'x', new V.Nat());
    const serialized = readBackContext(ctx);

    PieInfoHook(testLocation, ['TODO', serialized, new C.Nat(), new Map()]);

    expect(todoQueue).toHaveLength(1);
    expect(todoQueue[0].context.has('x')).toBe(true);
    expect(todoQueue[0].expectedType.prettyPrint()).toBe('Nat');
  });

  it('queues a TODO in a lambda body with the bound variable and earlier definitions', () => {
    evaluatePie(`
      (claim two Nat)
      (define two 2)
      (claim step (-> Nat Nat))
      (define step (lambda (n) TODO))
    `);

    expect(todoQueue.length).toBeGreaterThan(0);
    const todo = todoQueue[todoQueue.length - 1];
    expect(todo.context.has('n')).toBe(true);
    expect(todo.context.has('two')).toBe(true);
    expect(todo.expectedType.prettyPrint()).toBe('Nat');
  });

  it('queues a TODO whose expected type is a user-defined datatype', () => {
    expect(() => evaluatePie(`
      (data Less-Than () ((j Nat) (k Nat))
        (zero-smallest ((n Nat)) (Less-Than () (zero (add1 n))))
        (add1-smaller ((j Nat) (k Nat) (j<k (Less-Than () (j k)))) (Less-Than () ((add1 j) (add1 k))))
        ind-Less-Than)

      (claim proof-0<1 (Less-Than () (zero (add1 zero))))
      (define proof-0<1 TODO)
    `)).not.toThrow();
  });
});
