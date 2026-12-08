yarn run v1.22.22
$ jest
FAIL src/scheme-parser/transpiler/types/tokens/__tests__/group.ts
  ● Test suite failed to run

    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m38[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m38[0m test("Group.build() should reject empty elements", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m39[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m39[0m   expect(() => Group.build(invalidEmptyElements)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m42[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m42[0m test("Group.build() should accept an empty list", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m43[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m43[0m   expect(Group.build(validEmptyElements)).toBeInstanceOf(Group);
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m46[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m46[0m test("Group can be of singular unparenthesized element", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m47[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m47[0m   expect(Group.build(validNonParenElements)).toBeInstanceOf(Group);
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m50[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m50[0m test("Group of 1 singular element must be of data type", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m51[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m51[0m   expect(() => Group.build(invalidSingleElement)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m54[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m54[0m test("Group cannot be larger than 1 element if not parenthesized and not affector group", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m55[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m55[0m   expect(() => Group.build(invalidNonParenElements)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m58[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m58[0m test("Group can be of 2 elements if the first is an affector", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m59[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m59[0m   expect(Group.build(validAffectorElements)).toBeInstanceOf(Group);
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m62[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m62[0m test("Group cannot be of more than 2 elements if affector group", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m63[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m63[0m   expect(() => Group.build(invalidAffectorMoreElements)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m66[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m66[0m test("Group cannot be of less than 2 elements if affector group", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m67[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m67[0m   expect(() => Group.build(invalidAffectorLessElements)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m70[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m70[0m test("Group can be of more than 2 elements if parenthesized", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m71[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m71[0m   expect(Group.build(validParenElements)).toBeInstanceOf(Group);
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m74[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m74[0m test("Parenthesized group must have matching parentheses", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m75[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m75[0m   expect(() => Group.build(invalidParenElements)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m78[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m78[0m test("Group.build() should avoid nested singular groups", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m81[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m81[0m   expect(singleGroup).toBe(nestedGroup);
    [7m  [0m [91m  ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-vec.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m6[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m6[0m describe('basic test cases', () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m7[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m7[0m   it('first of one', () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m17[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m17[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m20[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m20[0m   it('first', () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m32[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m32[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m35[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m35[0m   it('rest', () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m47[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m47[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m50[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m50[0m   it('peas', () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m81[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m81[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m85[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m85[0m describe('ind-Vec test cases', () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m86[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m86[0m   it('vecnil case', () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m124[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m124[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m127[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m127[0m   it("Evaluate MyVec (parameterized and indexed)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m150[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m150[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-parser.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m9[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m9[0m describe("Inductive Types Parser", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m10[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m10[0m   it("Parse Bool (no params, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m37[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m37[0m     expect(() => testParser(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m40[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m40[0m   it("Parse MyNat (no params, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m64[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m64[0m     expect(() => testParser(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m67[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m67[0m   it("Parse MyList (parameterized, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m94[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m94[0m     expect(() => testParser(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m97[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m97[0m   it("Parse MyVec (parameterized and indexed)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m121[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m121[0m     expect(() => testParser(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m124[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m124[0m   it("Parse Less-Than (no params, indexed)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m150[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m150[0m     expect(() => testParser(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m153[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m153[0m   it("Parse MyEither (parameterized, no indices)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m180[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m180[0m     expect(() => testParser(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m184[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m184[0m describe("Keyword as variable name rejection", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m185[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m185[0m   it("should reject 'zero' as a variable name in claim", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m187[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m187[0m     expect(() => testParser(input)).toThrow("'zero' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m190[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m190[0m   it("should reject 'zero' as a variable name in define", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m192[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m192[0m     expect(() => testParser(input)).toThrow("'zero' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m195[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m195[0m   it("should reject 'add1' as a variable name in claim", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m197[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m197[0m     expect(() => testParser(input)).toThrow("'add1' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m200[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m200[0m   it("should reject 'Nat' as a variable name in claim", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m202[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m202[0m     expect(() => testParser(input)).toThrow("'Nat' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m205[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m205[0m   it("should reject 'lambda' as a variable name in define", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m208[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m208[0m     expect(() => testParser(input)).toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m211[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m211[0m   it("should reject 'nil' as a variable name in claim", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m213[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m213[0m     expect(() => testParser(input)).toThrow("'nil' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m216[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m216[0m   it("should reject 'cons' as a variable name in define", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m218[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m218[0m     expect(() => testParser(input)).toThrow("'cons' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m221[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m221[0m   it("should reject 'the' as a variable name in claim", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m223[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m223[0m     expect(() => testParser(input)).toThrow("'the' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m226[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m226[0m   it("should allow valid variable names", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m228[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m228[0m     expect(() => testParser(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m231[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m231[0m   it("should allow valid variable names with numbers", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m233[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m233[0m     expect(() => testParser(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/tests.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m16[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m16[0m describe("demo", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m18[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m18[0m   it("Pie demo", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m26[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m26[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m30[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m30[0m   it("Sigma demo", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m43[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m43[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m48[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m48[0m describe("Pie language tests", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m50[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m50[0m   it("Lambda with ind-List and ind-Nat", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m75[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m75[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m79[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m79[0m   it("ind-List test", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m94[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m94[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m98[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m98[0m   it("Simple lambda function", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m102[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m102[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m105[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m105[0m   it("Lambda with parameter named z", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m112[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m112[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m115[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m115[0m   it("which-Nat with non-zero argument", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m119[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m119[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m122[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m122[0m   it("which-Nat with zero argument", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m126[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m126[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m131[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m131[0m describe("Higher-order function tests", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m133[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m133[0m   it("Function that takes a function and an argument", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m148[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m148[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m151[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m151[0m   it("which-Nat with constant base case and function step case", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m162[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m162[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m165[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m165[0m   it("which-Nat with variable condition", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m188[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m188[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m192[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m192[0m describe("Advanced Pie language features", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m194[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m194[0m   it("Dependent type with Pi", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m207[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m207[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m210[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m210[0m   it("Dependent type with multiple parameters", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m225[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m225[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m228[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m228[0m   it("ind-Nat with constant values", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m232[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m232[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m235[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m235[0m   it("Addition function using ind-Nat", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m266[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m266[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m269[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m269[0m   it("Function type as a universe type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m273[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m273[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m276[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m276[0m   it("Pi type with explicit parameter names", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m281[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m281[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m284[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m284[0m   it("normType with Nat", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m288[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m288[0m     expect(normType(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m292[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m292[0m describe("Atom and Pair tests", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m294[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m294[0m   it("Quote literal", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m297[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m297[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m300[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m300[0m   it("Explicit atom type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m303[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m303[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m306[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m306[0m   it("Atom type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m311[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m311[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m314[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m314[0m   it("Pair type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m319[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m319[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m322[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m322[0m   it("Sigma type with multiple fields", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m331[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m331[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m334[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m334[0m   it("Pair construction", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m337[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m337[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m340[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m340[0m   it("Pair first projection", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m343[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m343[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m346[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m346[0m   it("Pair second projection", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m349[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m349[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m352[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m352[0m   it("Complex dependent function with pair", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m367[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m367[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m370[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m370[0m   it("Normalize sigma type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m373[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m373[0m     expect(normType(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m377[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m377[0m   it("test", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m392[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m392[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m395[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m395[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m398[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m398[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m401[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m401[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m422[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m422[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m425[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m425[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m431[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m431[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m434[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m434[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m440[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m440[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m443[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m443[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m461[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m461[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m464[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m464[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m482[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m482[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m485[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m485[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m488[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m488[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m493[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m493[0m describe('test_telescope', () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m494[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m494[0m   it('test0', () =>
    [7m   [0m [91m  ~~[0m

FAIL src/pie-interpreter/__tests__/test-tactics-example.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("examples", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("even and odd", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m121[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m121[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m124[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m124[0m   it("even and odd tactics", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m258[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m258[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m262[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m262[0m describe("demo", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m263[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m263[0m   it("Basic", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m292[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m292[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m296[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m296[0m describe("EliminateTactic Tests", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m298[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m298[0m   it("Simple Nat elimination - prove n = n", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m315[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m315[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-tactics-usability.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m10[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m10[0m describe("Tactic Usability Tests", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m12[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m12[0m   describe("IntroTactic + ExactTactic", () => {
    [7m  [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m14[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m14[0m     it("proves identity function and uses it", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m29[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m29[0m       expect(output).toContain("identity");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m30[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m30[0m       expect(output).toContain("5: Nat");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m33[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m33[0m     it("proves simple equality and uses it", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m63[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m63[0m       expect(output).toContain("+1=add1");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m64[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m64[0m       expect(output).toContain("add1=+1");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m65[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m65[0m       expect(output).toContain("(same 6)");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m69[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m69[0m   describe("EliminateNatTactic", () => {
    [7m  [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m71[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m71[0m     it("proves n=n using ind-Nat and uses it", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m101[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m101[0m       expect(output).toContain("n=n");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m102[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m102[0m       expect(output).toContain("symm-refl");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m103[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m103[0m       expect(output).toContain("(same 0)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m104[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m104[0m       expect(output).toContain("(same 5)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m107[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m107[0m     it("proves 0+n=n using ind-Nat and uses it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m137[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m137[0m       expect(output).toContain("0+n=n");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m138[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m138[0m       expect(output).toContain("0+0+n=n");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m139[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m139[0m       expect(output).toContain("(same 3)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m143[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m143[0m   describe("ExistsTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m145[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m145[0m     it("proves existential and uses car/cdr on it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m160[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m160[0m       expect(output).toContain("exists-nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m161[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m161[0m       expect(output).toContain("5: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m162[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m162[0m       expect(output).toContain("(same 5)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m165[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m165[0m     it("proves nested existential", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m181[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m181[0m       expect(output).toContain("nested-exists");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m182[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m182[0m       expect(output).toContain("3: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m183[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m183[0m       expect(output).toContain("4: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m187[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m187[0m   describe("LeftTactic and RightTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m189[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m189[0m     it("proves Either and eliminates it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m220[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m220[0m       expect(output).toContain("left-nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m221[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m221[0m       expect(output).toContain("right-atom");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m222[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m222[0m       expect(output).toContain("42: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m223[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m223[0m       expect(output).toContain("0: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m227[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m227[0m   describe("SpiltTactic (split-Pair)", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m229[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m229[0m     it("proves pair and uses components", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m244[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m244[0m       expect(output).toContain("pair-proof");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m245[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m245[0m       expect(output).toContain("10: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m246[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m246[0m       expect(output).toContain("20: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m250[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m250[0m   describe("EliminateListTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m252[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m252[0m     it("proves property about lists and uses it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m276[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m276[0m       expect(output).toContain("list-length-type");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m277[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m277[0m       expect(output).toContain("0: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m278[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m278[0m       expect(output).toContain("1: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m279[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m279[0m       expect(output).toContain("3: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m283[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m283[0m   describe("EliminateEitherTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m285[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m285[0m     it("proves and uses Either elimination", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m307[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m307[0m       expect(output).toContain("either-to-nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m308[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m308[0m       expect(output).toContain("42: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m309[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m309[0m       expect(output).toContain("0: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m312[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m312[0m     it("proves complex Either elimination with induction", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m344[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m344[0m       expect(output).toContain("add-either");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m345[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m345[0m       expect(output).toContain("5: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m346[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m346[0m       expect(output).toContain("103: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m350[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m350[0m   describe("ApplyTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m352[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m352[0m     it("proves goal using apply tactic and uses result", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m373[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m373[0m       expect(output).toContain("has-successor");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m374[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m374[0m       expect(output).toContain("6: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m375[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m375[0m       expect(output).toContain("11: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m379[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m379[0m   describe("Combined Tactics - Complex Proofs", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m381[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m381[0m     it("proves commutativity of addition at zero", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m409[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m409[0m       expect(output).toContain("+-comm-zero");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m410[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m410[0m       expect(output).toContain("(same 0)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m411[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m411[0m       expect(output).toContain("(same 3)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m414[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m414[0m     it("proves and uses function that depends on tactic proof", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m458[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m458[0m       expect(output).toContain("+-right-zero");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m459[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m459[0m       expect(output).toContain("simplify-with-zero");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m460[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m460[0m       expect(output).toContain("(same 5)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m461[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m461[0m       expect(output).toContain("(same 3)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m465[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m465[0m   describe("EliminateEqualTactic (ind-=)", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m467[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m467[0m     it("proves using equality elimination and uses it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m526[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m526[0m       expect(output).toContain("step-incr=add1");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m527[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m527[0m       expect(output).toContain("incr=add1");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m531[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m531[0m   describe("EliminateAbsurdTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m533[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m533[0m     it("proves from absurd and uses it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m554[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m554[0m       expect(output).toContain("absurd-elim");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m555[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m555[0m       expect(output).toContain("from-false-anything");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m559[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m559[0m   describe("Proof reuse and composition", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m561[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m561[0m     it("chains multiple tactic proofs together", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m599[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m599[0m       expect(output).toContain("succ-eq");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m600[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m600[0m       expect(output).toContain("double-succ-eq");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m601[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m601[0m       expect(output).toContain("(same 4)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m602[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m602[0m       expect(output).toContain("(same 7)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m607[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m607[0m describe("Tactic Error Cases", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m609[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m609[0m   it("fails when proof is incomplete", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m618[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m618[0m     expect(() => evaluatePie(str)).toThrow(/incomplete/i);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m621[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m621[0m   it("fails when exact provides wrong type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m629[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m629[0m     expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m632[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m632[0m   it("fails when intro used on non-Pi type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m641[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m641[0m     expect(() => evaluatePie(str)).toThrow(/non-function/i);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m644[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m644[0m   it("fails when elim-Nat used on non-Nat", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m656[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m656[0m     expect(() => evaluatePie(str)).toThrow(/non-Nat/i);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m660[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m660[0m describe("Tactic Integration with Regular Definitions", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m662[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m662[0m   it("mixes tactic and regular definitions", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m702[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m702[0m     expect(output).toContain("6: Nat");
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-indices.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-indices.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Parser Evaluate Integration Tests", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-indices.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("Evaluate myList (parameterized, no indices)", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-indices.ts[0m:[93m19[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m19[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-elimEqual.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-elimEqual.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("elimEqual", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimEqual.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("Basic", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimEqual.ts[0m:[93m71[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m71[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimEqual.ts[0m:[93m74[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m74[0m   it("Tactic", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimEqual.ts[0m:[93m139[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m139[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-elimlist.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m5[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m describe("elimlist", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m6[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m6[0m   it("Basic", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m66[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m66[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m69[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m69[0m   it("Tactic", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m130[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m130[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m134[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m134[0m describe('elimvec', () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m135[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m135[0m   it('Basic', () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m199[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m199[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m202[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m202[0m   it('Tactic', () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m268[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m268[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-either.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("left and right", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("left trivial", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m12[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m12[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m15[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m15[0m   it("left trivial tactic", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m25[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m25[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m28[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m28[0m   it("right trivial", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m37[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m37[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m42[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m42[0m describe("elim-Either", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m43[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m43[0m   it("trivial", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m56[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m56[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m59[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m59[0m   it("trivial tactic ver0", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m73[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m73[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m76[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m76[0m   it("trivial tactic ver1", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m94[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m94[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m97[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m97[0m   it("trivial tactic ver2", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m117[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m117[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m121[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m121[0m describe("Two-Fun tautology", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m122[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m122[0m   it("tautology with iter-Nat", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m181[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m181[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-eliminator.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-eliminator.ts[0m:[93m81[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m81[0m describe("doEliminator tests", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-eliminator.ts[0m:[93m83[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m83[0m   it("should handle list elimination", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-eliminator.ts[0m:[93m87[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m87[0m     expect(() => {
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-eliminator.ts[0m:[93m99[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m99[0m   it("should test list elimination with specific values", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-eliminator.ts[0m:[93m111[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m111[0m     expect(listResult).toBeDefined();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-then-apply.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("ThenTactic Tests", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("basic then block for Nat elimination", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m37[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m37[0m     expect(result).toContain("n+0=n");
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m40[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m40[0m   it("nested then blocks for Either elimination", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m93[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m93[0m     expect(result).toContain("even-or-odd");
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m97[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m97[0m describe("ApplyTactic Tests", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m98[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m98[0m   it("simple apply with function", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m109[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m109[0m     expect(result).toContain("goal");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m112[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m112[0m   it("apply with multi-argument function (curried)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m123[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m123[0m     expect(result).toContain("goal");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m126[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m126[0m   it("apply with dependent function for proof", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m139[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m139[0m     expect(result).toContain("three");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m143[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m143[0m describe("Combined then and apply", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m144[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m144[0m   it("then with apply inside", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m157[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m157[0m     expect(result).toContain("double-apply");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m161[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m161[0m describe("Apply with cong-add1 proof", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m162[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m162[0m   it("apply cong-add1 to transform equality goal", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m182[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m182[0m     expect(result).toContain("goal");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m186[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m186[0m describe("Compulsory then blocks", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m187[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m187[0m   it("should fail when 'then' is missing after elimination tactic", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m216[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m216[0m     expect(() => evaluatePie(str)).toThrow("Expected 'then' block to handle subgoal branch");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m219[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m219[0m   it("should fail when not enough 'then' blocks are provided", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m240[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m240[0m     expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m243[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m243[0m   it("should succeed when correct number of 'then' blocks are provided", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m267[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m267[0m     expect(result).toContain("n+0=n");
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-maybe-fin.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Maybe type", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("Maybe definition", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m14[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m14[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m17[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m17[0m   it("nothing constructor", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m34[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m34[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m37[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m37[0m   it("just constructor", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m55[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m55[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m59[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m59[0m describe("maybe-head and maybe-tail", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m60[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m60[0m   it("maybe-head definition", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m98[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m98[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m101[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m101[0m   it("maybe-tail definition", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m139[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m139[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m143[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m143[0m describe("list-ref", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m144[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m144[0m   it("list-ref with step-list-ref", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m225[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m225[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m229[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m229[0m describe("Absurd type", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m230[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m230[0m   it("similarly-absurd identity", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m239[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m239[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m242[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m242[0m   it("ind-Absurd usage", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m254[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m254[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m258[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m258[0m describe("Fin type", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m259[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m259[0m   it("Fin definition", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m278[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m278[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m281[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m281[0m   it("fzero constructor", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m316[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m316[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m319[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m319[0m   it("fadd1 constructor", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m357[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m357[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m361[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m361[0m describe("vec-ref", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m362[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m362[0m   it("base-vec-ref with ind-Absurd", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m392[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m392[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m395[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m395[0m   it("step-vec-ref definition", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m437[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m437[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m440[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m440[0m   it("complete vec-ref definition", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m508[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m508[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m511[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m511[0m   it("vec-ref with menu example", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m630[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m630[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-parse-evaluate.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Parser Evaluate Integration Tests", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("Evaluate Bool (no params, no indices)", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m32[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m32[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m35[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m35[0m   it("Evaluate MyNat (no params, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m59[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m59[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m62[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m62[0m   it("Evaluate MyList (parameterized, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m89[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m89[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m92[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m92[0m   it("Evaluate MyVec (parameterized and indexed)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m116[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m116[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m119[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m119[0m   it("Evaluate Less-Than (no params, indexed)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m145[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m145[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m148[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m148[0m   it("Evaluate MyEither (parameterized, no indices)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m175[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m175[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-data-type.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Test datatype definition only", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("Define Subtype", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m16[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m16[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m19[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m19[0m   it("Evaluate Less-Than (no params, indexed)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m46[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m46[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m50[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m50[0m describe("Test subtyping", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m51[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m51[0m   it("Evaluate Bool (no params, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m136[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m136[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-check-same.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m7[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m7[0m describe("check-same", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m8[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m8[0m   it("succeeds when left and right are the same (Atom 'a 'a)", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m10[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m10[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m13[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m13[0m     expect(out).toBe("");
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m16[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m16[0m   it("throws when left and right differ (Atom 'a 'b)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m18[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m18[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m21[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m21[0m   it("succeeds for Nat equality (0 0)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m23[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m23[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m26[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m26[0m   it("fails for Nat inequality (0 1)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m28[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m28[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m31[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m31[0m   it("normalizes Nat before comparing ((add1 0) 1)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m33[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m33[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m36[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m36[0m   it("fails when terms don't have the claimed type (Atom 'a 0)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m38[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m38[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-demo.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m5[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m describe("Demo", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m6[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m6[0m   it("Pie Demo", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m53[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m53[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m59[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m59[0m describe("Demo2", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m60[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m60[0m   it("Pie Demo2", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m182[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m182[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m186[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m186[0m describe("False_demo", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m187[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m187[0m   it("Pie demo", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m244[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m244[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m248[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m248[0m describe("And_demo", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m249[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m249[0m   it("Pie demo", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m262[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m262[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m266[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m266[0m describe("Or_demo", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m267[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m267[0m   it("Pie demo", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m325[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m325[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m328[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m328[0m   it("Addition over nats", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m339[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m339[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m342[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m342[0m   it("factorial", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m356[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m356[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m359[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m359[0m   it("construct vector", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m365[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m365[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m367[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m367[0m   it("construct vector through replicate function", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m390[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m390[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-check-same-collections.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m3[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m3[0m describe("check-same collections (List, Vec)", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("List: nil equals nil", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m7[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m7[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m10[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m10[0m   it("List: simple cons equals same structure", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m12[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m12[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m15[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m15[0m   it("List: cons with two items equals same structure", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m17[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m17[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m20[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m20[0m   it("List: inequality by element value", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m22[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m22[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m25[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m25[0m   it("List: inequality by length", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m27[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m27[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m31[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m31[0m   it("Vec: empty vectors equal", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m33[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m33[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m36[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m36[0m   it("Vec: length-1 vectors with same element equal", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m38[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m38[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m41[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m41[0m   it("Vec: length-2 vectors with same elements equal", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m43[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m43[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m46[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m46[0m   it("Vec: inequality by element value", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m48[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m48[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m51[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m51[0m   it("Vec: inequality by length", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m53[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m53[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-check-same-advanced.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-check-same-advanced.ts[0m:[93m3[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m3[0m describe("check-same advanced (higher-order with Absurd and =)", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-advanced.ts[0m:[93m4[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m   it("Distinct selector functions can be definitionally equal (empty domain)", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-advanced.ts[0m:[93m15[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m15[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-advanced.ts[0m:[93m18[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m18[0m   it("Alpha-equivalent functions are equal", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-advanced.ts[0m:[93m29[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m29[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-and.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Pair (and) tests", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m5[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m     it("creates a simple Pair with cons", () => {
    [7m [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m12[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m12[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m14[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m14[0m         expect(result).toContain("test_and :");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m15[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m15[0m         expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m16[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m16[0m         expect(result).toContain("Nat");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m19[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m19[0m     it("creates a Pair with different values", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m26[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m26[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m28[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m28[0m         expect(result).toContain("pair_test :");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m29[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m29[0m         expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m30[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m30[0m         expect(result).toContain("pair_test = (cons 0 1)");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m33[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m33[0m     it("creates a Pair of different types", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m40[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m40[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m42[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m42[0m         expect(result).toContain("mixed_pair :");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m43[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m43[0m         expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m44[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m44[0m         expect(result).toContain("Atom");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m47[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m47[0m     it("uses car to extract first element", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m56[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m56[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m58[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m58[0m         expect(result).toContain("1:");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m59[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m59[0m         expect(result).toContain("Nat");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m62[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m62[0m     it("uses cdr to extract second element", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m71[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m71[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m73[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m73[0m         expect(result).toContain("2:");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m74[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m74[0m         expect(result).toContain("Nat");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m77[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m77[0m     it("creates nested Pairs", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m84[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m84[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m86[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m86[0m         expect(result).toContain("nested :");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m87[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m87[0m         expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m88[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m88[0m         expect(result).toContain("nested = (cons (cons 0 1) 'test)");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m91[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m91[0m     describe("tactic-based definitions", () => {
    [7m  [0m [91m    ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m92[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m92[0m         it("creates Pair using exists tactic", () => {
    [7m  [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m100[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m100[0m             expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m102[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m102[0m             expect(result).toContain("test_and :");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m103[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m103[0m             expect(result).toContain("test_and = (cons 0 0)");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m106[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m106[0m         it("creates Pair using split-Pair tactic", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m115[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m115[0m             expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m117[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m117[0m             expect(result).toContain("test_and :");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m118[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m118[0m             expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m119[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m119[0m             expect(result).toContain("test_and = (cons 0 0)");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m122[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m122[0m         it("creates Pair with different values using split-Pair tactic", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m131[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m131[0m             expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m133[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m133[0m             expect(result).toContain("pair_vals :");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m134[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m134[0m             expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m135[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m135[0m             expect(result).toContain("pair_vals = (cons 1 2)");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m138[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m138[0m         it("creates Pair of mixed types using split-Pair tactic", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m147[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m147[0m             expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m149[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m149[0m             expect(result).toContain("mixed :");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m150[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m150[0m             expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m151[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m151[0m             expect(result).toContain("mixed = (cons 0 'foo)");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m155[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m155[0m     describe("error cases", () => {
    [7m   [0m [91m    ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m156[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m156[0m         it("fails when types don't match", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m163[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m163[0m             expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m166[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m166[0m         it("fails when using car on non-Pair", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m169[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m169[0m             expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m172[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m172[0m         it("fails when using cdr on non-Pair", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m175[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m175[0m             expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m            ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-absurd.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Absurd (empty type)", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   describe("basic elimination principle", () => {
    [7m [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m6[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m6[0m     it("defines ind-Absurd eliminator manually", () => {
    [7m [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m15[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m15[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m17[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m17[0m       expect(result).toContain("test_absurd :");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m18[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m18[0m       expect(result).toContain("Absurd");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m21[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m21[0m     it("eliminates Absurd to prove Nat", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m29[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m29[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m31[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m31[0m       expect(result).toContain("absurd-to-nat :");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m32[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m32[0m       expect(result).toContain("Absurd");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m33[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m33[0m       expect(result).toContain("Nat");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m36[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m36[0m     it("eliminates Absurd to prove Atom", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m44[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m44[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m46[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m46[0m       expect(result).toContain("absurd-to-atom");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m49[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m49[0m     it("eliminates Absurd to prove any type", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m58[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m58[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m60[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m60[0m       expect(result).toContain("absurd-elim");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m61[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m61[0m       expect(result).toContain("Π"); // Pi type
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m65[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m65[0m   describe("tactic-based definitions", () => {
    [7m  [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m66[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m66[0m     it("uses elim-Absurd tactic", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m76[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m76[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m78[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m78[0m       expect(result).toContain("test_absurd :");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m79[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m79[0m       expect(result).toContain("Absurd");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m82[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m82[0m     it("proves Nat from Absurd using tactics", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m90[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m90[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m92[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m92[0m       expect(result).toContain("from-absurd");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m95[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m95[0m     it("proves polymorphic eliminator using tactics", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m105[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m105[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m107[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m107[0m       expect(result).toContain("absurd-elim");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m111[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m111[0m   describe("ex falso quodlibet (from falsehood, anything)", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m112[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m112[0m     it("proves anything from Absurd - Nat case", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m120[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m120[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m122[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m122[0m       expect(result).toContain("anything-from-false");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m125[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m125[0m     it("proves a Pair from Absurd", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m133[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m133[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m135[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m135[0m       expect(result).toContain("pair-from-false");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m136[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m136[0m       expect(result).toContain("Σ"); // Pair is Sigma type
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m139[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m139[0m     it("proves higher-order type from Absurd", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m147[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m147[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m149[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m149[0m       expect(result).toContain("function-from-false");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m153[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m153[0m   describe("composition with other proofs", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m154[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m154[0m     it("uses absurd eliminator in another proof", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m171[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m171[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m173[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m173[0m       expect(result).toContain("absurd-elim");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m174[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m174[0m       expect(result).toContain("from-false-nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m177[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m177[0m     it("eliminates Absurd in nested context", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m185[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m185[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m187[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m187[0m       expect(result).toContain("nested-absurd");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m191[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m191[0m   describe("error cases", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m192[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m192[0m     it("fails when not providing Absurd value to ind-Absurd", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m199[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m199[0m       expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m202[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m202[0m     it("fails with incorrect type in eliminator", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m210[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m210[0m       expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m      ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-alpha.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m6[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m6[0m describe("alpha equivalence", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m8[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m8[0m   describe("Variable tests", () => {
    [7m [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m9[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m9[0m     it("should check alpha equivalence of bound variables with different names", () => {
    [7m [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m13[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m13[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m16[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m16[0m     it("should check alpha equivalence of lambda expressions with different parameter names", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m20[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m20[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m23[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m23[0m     it("should distinguish bound from free variables", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m27[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m27[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m30[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m30[0m     it("should check equivalence of same free variables", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m34[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m34[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m37[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m37[0m     it("should distinguish different free variables", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m41[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m41[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m45[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m45[0m   describe("Lambda expression tests", () => {
    [7m  [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m46[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m46[0m     it("should handle nested lambda expressions", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m50[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m50[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m53[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m53[0m     it("should distinguish different variable references in nested lambdas", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m57[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m57[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m60[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m60[0m     it("should handle shadowing correctly", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m64[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m64[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m68[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m68[0m   describe("Pi type tests", () => {
    [7m  [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m69[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m69[0m     it("should handle dependent function types", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m74[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m74[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m77[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m77[0m     it("should distinguish Pi types with different argument types", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m81[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m81[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m84[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m84[0m     it("should handle Pi types with free variables in body", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m88[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m88[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m91[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m91[0m     it("should handle function types (non-dependent Pi)", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m96[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m96[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m100[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m100[0m   describe("Sigma type tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m101[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m101[0m     it("should handle dependent pair types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m106[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m106[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m109[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m109[0m     it("should handle nested Sigma types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m114[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m114[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m117[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m117[0m     it("should handle Sigma types with free variables in body", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m121[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m121[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m124[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m124[0m   describe("Application tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m125[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m125[0m     it("should handle simple applications", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m129[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m129[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m132[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m132[0m     it("should distinguish different applications", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m136[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m136[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m139[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m139[0m     it("should handle nested applications", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m154[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m154[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m158[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m158[0m   describe("Natural number tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m159[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m159[0m     it("should handle zero", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m160[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m160[0m       expect(alphaEquiv(new C.Zero(), new C.Zero())).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m163[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m163[0m     it("should handle add1", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m167[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m167[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m170[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m170[0m     it("should distinguish different natural numbers", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m174[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m174[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m178[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m178[0m   describe("Quote tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m179[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m179[0m     it("should handle atom quotes", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m183[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m183[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m186[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m186[0m     it("should distinguish different quotes", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m190[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m190[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m194[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m194[0m   describe("Pair tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m195[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m195[0m     it("should handle cons expressions", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m199[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m199[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m202[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m202[0m     it("should handle car and cdr", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m207[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m207[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m211[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m211[0m   describe("List tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m212[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m212[0m     it("should handle list types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m216[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m216[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m219[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m219[0m     it("should handle nil", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m220[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m220[0m       expect(alphaEquiv(new C.Nil(), new C.Nil())).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m223[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m223[0m     it("should handle list cons", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m227[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m227[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m231[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m231[0m   describe("Equality tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m232[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m232[0m     it("should handle equality types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m236[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m236[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m239[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m239[0m     it("should handle same", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m243[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m243[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m246[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m246[0m     it("should handle replace", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m254[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m254[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m258[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m258[0m   describe("Vector tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m259[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m259[0m     it("should handle vector types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m263[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m263[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m266[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m266[0m     it("should handle vecnil", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m267[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m267[0m       expect(alphaEquiv(new C.VecNil(), new C.VecNil())).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m270[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m270[0m     it("should handle vec::", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m274[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m274[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m278[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m278[0m   describe("Either tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m279[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m279[0m     it("should handle Either types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m283[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m283[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m286[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m286[0m     it("should handle left and right", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m290[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m290[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m295[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m295[0m       expect(alphaEquiv(expr3, expr4)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m298[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m298[0m     it("should distinguish left from right", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m302[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m302[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m306[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m306[0m   describe("The annotation tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m307[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m307[0m     it("should handle type annotations", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m311[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m311[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m314[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m314[0m     it("should handle the annotations with bound variables", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m318[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m318[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m322[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m322[0m   describe("Complex expression tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m323[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m323[0m     it("should handle complex nested expressions", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m333[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m333[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m336[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m336[0m     it("should handle dependent types with applications", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m348[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m348[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m351[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m351[0m     it("should distinguish structurally different expressions", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m355[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m355[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m359[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m359[0m   describe("Edge cases", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m360[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m360[0m     it("should handle empty expressions correctly", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m361[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m361[0m       expect(alphaEquiv(new C.Sole(), new C.Sole())).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m364[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m364[0m     it("should handle completely different expression types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m365[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m365[0m       expect(alphaEquiv(new C.Nat(), new C.Lambda('x', new C.VarName('x')))).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m368[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m368[0m     it("should handle self-referencing expressions", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m372[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m372[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m

Summary of all failing tests
FAIL src/scheme-parser/transpiler/types/tokens/__tests__/group.ts
  ● Test suite failed to run

    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m38[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m38[0m test("Group.build() should reject empty elements", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m39[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m39[0m   expect(() => Group.build(invalidEmptyElements)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m42[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m42[0m test("Group.build() should accept an empty list", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m43[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m43[0m   expect(Group.build(validEmptyElements)).toBeInstanceOf(Group);
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m46[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m46[0m test("Group can be of singular unparenthesized element", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m47[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m47[0m   expect(Group.build(validNonParenElements)).toBeInstanceOf(Group);
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m50[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m50[0m test("Group of 1 singular element must be of data type", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m51[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m51[0m   expect(() => Group.build(invalidSingleElement)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m54[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m54[0m test("Group cannot be larger than 1 element if not parenthesized and not affector group", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m55[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m55[0m   expect(() => Group.build(invalidNonParenElements)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m58[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m58[0m test("Group can be of 2 elements if the first is an affector", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m59[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m59[0m   expect(Group.build(validAffectorElements)).toBeInstanceOf(Group);
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m62[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m62[0m test("Group cannot be of more than 2 elements if affector group", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m63[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m63[0m   expect(() => Group.build(invalidAffectorMoreElements)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m66[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m66[0m test("Group cannot be of less than 2 elements if affector group", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m67[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m67[0m   expect(() => Group.build(invalidAffectorLessElements)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m70[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m70[0m test("Group can be of more than 2 elements if parenthesized", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m71[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m71[0m   expect(Group.build(validParenElements)).toBeInstanceOf(Group);
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m74[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m74[0m test("Parenthesized group must have matching parentheses", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m75[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m75[0m   expect(() => Group.build(invalidParenElements)).toThrow();
    [7m  [0m [91m  ~~~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m78[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'test'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m78[0m test("Group.build() should avoid nested singular groups", () => {
    [7m  [0m [91m~~~~[0m
    [96msrc/scheme-parser/transpiler/types/tokens/__tests__/group.ts[0m:[93m81[0m:[93m3[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m81[0m   expect(singleGroup).toBe(nestedGroup);
    [7m  [0m [91m  ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-vec.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m6[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m6[0m describe('basic test cases', () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m7[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m7[0m   it('first of one', () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m17[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m17[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m20[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m20[0m   it('first', () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m32[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m32[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m35[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m35[0m   it('rest', () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m47[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m47[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m50[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m50[0m   it('peas', () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m81[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m81[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m85[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m85[0m describe('ind-Vec test cases', () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m86[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m86[0m   it('vecnil case', () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m124[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m124[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m127[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m127[0m   it("Evaluate MyVec (parameterized and indexed)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-vec.ts[0m:[93m150[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m150[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-parser.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m9[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m9[0m describe("Inductive Types Parser", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m10[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m10[0m   it("Parse Bool (no params, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m37[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m37[0m     expect(() => testParser(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m40[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m40[0m   it("Parse MyNat (no params, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m64[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m64[0m     expect(() => testParser(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m67[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m67[0m   it("Parse MyList (parameterized, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m94[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m94[0m     expect(() => testParser(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m97[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m97[0m   it("Parse MyVec (parameterized and indexed)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m121[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m121[0m     expect(() => testParser(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m124[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m124[0m   it("Parse Less-Than (no params, indexed)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m150[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m150[0m     expect(() => testParser(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m153[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m153[0m   it("Parse MyEither (parameterized, no indices)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m180[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m180[0m     expect(() => testParser(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m184[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m184[0m describe("Keyword as variable name rejection", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m185[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m185[0m   it("should reject 'zero' as a variable name in claim", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m187[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m187[0m     expect(() => testParser(input)).toThrow("'zero' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m190[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m190[0m   it("should reject 'zero' as a variable name in define", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m192[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m192[0m     expect(() => testParser(input)).toThrow("'zero' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m195[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m195[0m   it("should reject 'add1' as a variable name in claim", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m197[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m197[0m     expect(() => testParser(input)).toThrow("'add1' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m200[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m200[0m   it("should reject 'Nat' as a variable name in claim", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m202[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m202[0m     expect(() => testParser(input)).toThrow("'Nat' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m205[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m205[0m   it("should reject 'lambda' as a variable name in define", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m208[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m208[0m     expect(() => testParser(input)).toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m211[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m211[0m   it("should reject 'nil' as a variable name in claim", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m213[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m213[0m     expect(() => testParser(input)).toThrow("'nil' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m216[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m216[0m   it("should reject 'cons' as a variable name in define", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m218[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m218[0m     expect(() => testParser(input)).toThrow("'cons' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m221[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m221[0m   it("should reject 'the' as a variable name in claim", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m223[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m223[0m     expect(() => testParser(input)).toThrow("'the' is a keyword and cannot be used as a variable name");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m226[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m226[0m   it("should allow valid variable names", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m228[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m228[0m     expect(() => testParser(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m231[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m231[0m   it("should allow valid variable names with numbers", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parser.ts[0m:[93m233[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m233[0m     expect(() => testParser(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/tests.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m16[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m16[0m describe("demo", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m18[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m18[0m   it("Pie demo", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m26[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m26[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m30[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m30[0m   it("Sigma demo", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m43[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m43[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m48[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m48[0m describe("Pie language tests", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m50[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m50[0m   it("Lambda with ind-List and ind-Nat", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m75[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m75[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m79[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m79[0m   it("ind-List test", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m94[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m94[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m98[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m98[0m   it("Simple lambda function", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m102[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m102[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m105[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m105[0m   it("Lambda with parameter named z", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m112[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m112[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m115[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m115[0m   it("which-Nat with non-zero argument", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m119[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m119[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m122[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m122[0m   it("which-Nat with zero argument", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m126[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m126[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m131[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m131[0m describe("Higher-order function tests", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m133[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m133[0m   it("Function that takes a function and an argument", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m148[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m148[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m151[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m151[0m   it("which-Nat with constant base case and function step case", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m162[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m162[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m165[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m165[0m   it("which-Nat with variable condition", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m188[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m188[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m192[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m192[0m describe("Advanced Pie language features", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m194[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m194[0m   it("Dependent type with Pi", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m207[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m207[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m210[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m210[0m   it("Dependent type with multiple parameters", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m225[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m225[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m228[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m228[0m   it("ind-Nat with constant values", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m232[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m232[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m235[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m235[0m   it("Addition function using ind-Nat", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m266[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m266[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m269[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m269[0m   it("Function type as a universe type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m273[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m273[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m276[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m276[0m   it("Pi type with explicit parameter names", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m281[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m281[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m284[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m284[0m   it("normType with Nat", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m288[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m288[0m     expect(normType(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m292[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m292[0m describe("Atom and Pair tests", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m294[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m294[0m   it("Quote literal", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m297[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m297[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m300[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m300[0m   it("Explicit atom type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m303[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m303[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m306[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m306[0m   it("Atom type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m311[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m311[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m314[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m314[0m   it("Pair type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m319[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m319[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m322[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m322[0m   it("Sigma type with multiple fields", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m331[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m331[0m     expect(represent(context, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m334[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m334[0m   it("Pair construction", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m337[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m337[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m340[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m340[0m   it("Pair first projection", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m343[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m343[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m346[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m346[0m   it("Pair second projection", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m349[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m349[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m352[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m352[0m   it("Complex dependent function with pair", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m367[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m367[0m     expect(represent(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m370[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m370[0m   it("Normalize sigma type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m373[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m373[0m     expect(normType(initCtx, src)).toEqual(actual);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m377[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m377[0m   it("test", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m392[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m392[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m395[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m395[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m398[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m398[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m401[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m401[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m422[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m422[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m425[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m425[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m431[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m431[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m434[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m434[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m440[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m440[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m443[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m443[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m461[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m461[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m464[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m464[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m482[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m482[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m485[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m485[0m   it("", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m488[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m488[0m     expect(normalize((represent(initCtx, parsePie(src)) as go<C.Core>).result.prettyPrint())).toEqual(actual.replace(/\s+/g, ' ').trim());
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m493[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m493[0m describe('test_telescope', () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/tests.ts[0m:[93m494[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m494[0m   it('test0', () =>
    [7m   [0m [91m  ~~[0m

FAIL src/pie-interpreter/__tests__/test-tactics-example.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("examples", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("even and odd", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m121[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m121[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m124[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m124[0m   it("even and odd tactics", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m258[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m258[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m262[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m262[0m describe("demo", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m263[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m263[0m   it("Basic", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m292[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m292[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m296[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m296[0m describe("EliminateTactic Tests", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m298[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m298[0m   it("Simple Nat elimination - prove n = n", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-example.ts[0m:[93m315[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m315[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-tactics-usability.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m10[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m10[0m describe("Tactic Usability Tests", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m12[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m12[0m   describe("IntroTactic + ExactTactic", () => {
    [7m  [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m14[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m14[0m     it("proves identity function and uses it", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m29[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m29[0m       expect(output).toContain("identity");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m30[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m30[0m       expect(output).toContain("5: Nat");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m33[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m33[0m     it("proves simple equality and uses it", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m63[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m63[0m       expect(output).toContain("+1=add1");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m64[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m64[0m       expect(output).toContain("add1=+1");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m65[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m65[0m       expect(output).toContain("(same 6)");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m69[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m69[0m   describe("EliminateNatTactic", () => {
    [7m  [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m71[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m71[0m     it("proves n=n using ind-Nat and uses it", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m101[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m101[0m       expect(output).toContain("n=n");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m102[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m102[0m       expect(output).toContain("symm-refl");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m103[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m103[0m       expect(output).toContain("(same 0)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m104[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m104[0m       expect(output).toContain("(same 5)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m107[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m107[0m     it("proves 0+n=n using ind-Nat and uses it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m137[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m137[0m       expect(output).toContain("0+n=n");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m138[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m138[0m       expect(output).toContain("0+0+n=n");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m139[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m139[0m       expect(output).toContain("(same 3)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m143[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m143[0m   describe("ExistsTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m145[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m145[0m     it("proves existential and uses car/cdr on it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m160[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m160[0m       expect(output).toContain("exists-nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m161[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m161[0m       expect(output).toContain("5: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m162[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m162[0m       expect(output).toContain("(same 5)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m165[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m165[0m     it("proves nested existential", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m181[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m181[0m       expect(output).toContain("nested-exists");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m182[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m182[0m       expect(output).toContain("3: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m183[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m183[0m       expect(output).toContain("4: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m187[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m187[0m   describe("LeftTactic and RightTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m189[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m189[0m     it("proves Either and eliminates it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m220[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m220[0m       expect(output).toContain("left-nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m221[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m221[0m       expect(output).toContain("right-atom");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m222[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m222[0m       expect(output).toContain("42: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m223[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m223[0m       expect(output).toContain("0: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m227[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m227[0m   describe("SpiltTactic (split-Pair)", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m229[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m229[0m     it("proves pair and uses components", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m244[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m244[0m       expect(output).toContain("pair-proof");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m245[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m245[0m       expect(output).toContain("10: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m246[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m246[0m       expect(output).toContain("20: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m250[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m250[0m   describe("EliminateListTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m252[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m252[0m     it("proves property about lists and uses it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m276[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m276[0m       expect(output).toContain("list-length-type");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m277[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m277[0m       expect(output).toContain("0: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m278[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m278[0m       expect(output).toContain("1: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m279[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m279[0m       expect(output).toContain("3: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m283[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m283[0m   describe("EliminateEitherTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m285[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m285[0m     it("proves and uses Either elimination", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m307[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m307[0m       expect(output).toContain("either-to-nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m308[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m308[0m       expect(output).toContain("42: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m309[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m309[0m       expect(output).toContain("0: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m312[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m312[0m     it("proves complex Either elimination with induction", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m344[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m344[0m       expect(output).toContain("add-either");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m345[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m345[0m       expect(output).toContain("5: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m346[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m346[0m       expect(output).toContain("103: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m350[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m350[0m   describe("ApplyTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m352[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m352[0m     it("proves goal using apply tactic and uses result", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m373[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m373[0m       expect(output).toContain("has-successor");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m374[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m374[0m       expect(output).toContain("6: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m375[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m375[0m       expect(output).toContain("11: Nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m379[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m379[0m   describe("Combined Tactics - Complex Proofs", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m381[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m381[0m     it("proves commutativity of addition at zero", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m409[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m409[0m       expect(output).toContain("+-comm-zero");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m410[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m410[0m       expect(output).toContain("(same 0)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m411[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m411[0m       expect(output).toContain("(same 3)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m414[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m414[0m     it("proves and uses function that depends on tactic proof", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m458[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m458[0m       expect(output).toContain("+-right-zero");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m459[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m459[0m       expect(output).toContain("simplify-with-zero");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m460[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m460[0m       expect(output).toContain("(same 5)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m461[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m461[0m       expect(output).toContain("(same 3)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m465[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m465[0m   describe("EliminateEqualTactic (ind-=)", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m467[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m467[0m     it("proves using equality elimination and uses it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m526[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m526[0m       expect(output).toContain("step-incr=add1");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m527[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m527[0m       expect(output).toContain("incr=add1");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m531[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m531[0m   describe("EliminateAbsurdTactic", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m533[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m533[0m     it("proves from absurd and uses it", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m554[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m554[0m       expect(output).toContain("absurd-elim");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m555[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m555[0m       expect(output).toContain("from-false-anything");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m559[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m559[0m   describe("Proof reuse and composition", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m561[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m561[0m     it("chains multiple tactic proofs together", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m599[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m599[0m       expect(output).toContain("succ-eq");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m600[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m600[0m       expect(output).toContain("double-succ-eq");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m601[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m601[0m       expect(output).toContain("(same 4)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m602[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m602[0m       expect(output).toContain("(same 7)");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m607[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m607[0m describe("Tactic Error Cases", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m609[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m609[0m   it("fails when proof is incomplete", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m618[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m618[0m     expect(() => evaluatePie(str)).toThrow(/incomplete/i);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m621[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m621[0m   it("fails when exact provides wrong type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m629[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m629[0m     expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m632[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m632[0m   it("fails when intro used on non-Pi type", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m641[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m641[0m     expect(() => evaluatePie(str)).toThrow(/non-function/i);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m644[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m644[0m   it("fails when elim-Nat used on non-Nat", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m656[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m656[0m     expect(() => evaluatePie(str)).toThrow(/non-Nat/i);
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m660[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m660[0m describe("Tactic Integration with Regular Definitions", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m662[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m662[0m   it("mixes tactic and regular definitions", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-tactics-usability.ts[0m:[93m702[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m702[0m     expect(output).toContain("6: Nat");
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-indices.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-indices.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Parser Evaluate Integration Tests", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-indices.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("Evaluate myList (parameterized, no indices)", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-indices.ts[0m:[93m19[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m19[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-elimEqual.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-elimEqual.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("elimEqual", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimEqual.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("Basic", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimEqual.ts[0m:[93m71[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m71[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimEqual.ts[0m:[93m74[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m74[0m   it("Tactic", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimEqual.ts[0m:[93m139[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m139[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-elimlist.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m5[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m describe("elimlist", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m6[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m6[0m   it("Basic", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m66[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m66[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m69[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m69[0m   it("Tactic", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m130[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m130[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m134[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m134[0m describe('elimvec', () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m135[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m135[0m   it('Basic', () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m199[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m199[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m202[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m202[0m   it('Tactic', () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-elimlist.ts[0m:[93m268[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m268[0m     expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-either.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("left and right", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("left trivial", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m12[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m12[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m15[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m15[0m   it("left trivial tactic", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m25[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m25[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m28[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m28[0m   it("right trivial", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m37[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m37[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m42[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m42[0m describe("elim-Either", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m43[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m43[0m   it("trivial", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m56[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m56[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m59[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m59[0m   it("trivial tactic ver0", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m73[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m73[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m76[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m76[0m   it("trivial tactic ver1", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m94[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m94[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m97[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m97[0m   it("trivial tactic ver2", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m117[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m117[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m121[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m121[0m describe("Two-Fun tautology", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m122[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m122[0m   it("tautology with iter-Nat", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-either.ts[0m:[93m181[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m181[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-eliminator.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-eliminator.ts[0m:[93m81[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m81[0m describe("doEliminator tests", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-eliminator.ts[0m:[93m83[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m83[0m   it("should handle list elimination", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-eliminator.ts[0m:[93m87[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m87[0m     expect(() => {
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-eliminator.ts[0m:[93m99[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m99[0m   it("should test list elimination with specific values", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-eliminator.ts[0m:[93m111[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m111[0m     expect(listResult).toBeDefined();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-then-apply.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("ThenTactic Tests", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("basic then block for Nat elimination", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m37[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m37[0m     expect(result).toContain("n+0=n");
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m40[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m40[0m   it("nested then blocks for Either elimination", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m93[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m93[0m     expect(result).toContain("even-or-odd");
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m97[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m97[0m describe("ApplyTactic Tests", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m98[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m98[0m   it("simple apply with function", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m109[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m109[0m     expect(result).toContain("goal");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m112[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m112[0m   it("apply with multi-argument function (curried)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m123[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m123[0m     expect(result).toContain("goal");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m126[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m126[0m   it("apply with dependent function for proof", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m139[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m139[0m     expect(result).toContain("three");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m143[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m143[0m describe("Combined then and apply", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m144[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m144[0m   it("then with apply inside", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m157[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m157[0m     expect(result).toContain("double-apply");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m161[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m161[0m describe("Apply with cong-add1 proof", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m162[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m162[0m   it("apply cong-add1 to transform equality goal", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m182[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m182[0m     expect(result).toContain("goal");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m186[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m186[0m describe("Compulsory then blocks", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m187[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m187[0m   it("should fail when 'then' is missing after elimination tactic", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m216[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m216[0m     expect(() => evaluatePie(str)).toThrow("Expected 'then' block to handle subgoal branch");
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m219[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m219[0m   it("should fail when not enough 'then' blocks are provided", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m240[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m240[0m     expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m243[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m243[0m   it("should succeed when correct number of 'then' blocks are provided", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-then-apply.ts[0m:[93m267[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m267[0m     expect(result).toContain("n+0=n");
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-maybe-fin.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Maybe type", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("Maybe definition", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m14[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m14[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m17[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m17[0m   it("nothing constructor", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m34[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m34[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m37[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m37[0m   it("just constructor", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m55[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m55[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m59[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m59[0m describe("maybe-head and maybe-tail", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m60[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m60[0m   it("maybe-head definition", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m98[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m98[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m101[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m101[0m   it("maybe-tail definition", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m139[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m139[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m143[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m143[0m describe("list-ref", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m144[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m144[0m   it("list-ref with step-list-ref", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m225[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m225[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m229[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m229[0m describe("Absurd type", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m230[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m230[0m   it("similarly-absurd identity", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m239[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m239[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m242[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m242[0m   it("ind-Absurd usage", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m254[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m254[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m258[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m258[0m describe("Fin type", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m259[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m259[0m   it("Fin definition", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m278[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m278[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m281[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m281[0m   it("fzero constructor", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m316[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m316[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m319[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m319[0m   it("fadd1 constructor", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m357[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m357[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m361[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m361[0m describe("vec-ref", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m362[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m362[0m   it("base-vec-ref with ind-Absurd", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m392[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m392[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m395[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m395[0m   it("step-vec-ref definition", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m437[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m437[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m440[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m440[0m   it("complete vec-ref definition", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m508[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m508[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m511[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m511[0m   it("vec-ref with menu example", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-maybe-fin.ts[0m:[93m630[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m630[0m     expect(() => evaluatePie(str)).not.toThrow()
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-parse-evaluate.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Parser Evaluate Integration Tests", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("Evaluate Bool (no params, no indices)", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m32[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m32[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m35[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m35[0m   it("Evaluate MyNat (no params, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m59[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m59[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m62[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m62[0m   it("Evaluate MyList (parameterized, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m89[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m89[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m92[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m92[0m   it("Evaluate MyVec (parameterized and indexed)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m116[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m116[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m119[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m119[0m   it("Evaluate Less-Than (no params, indexed)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m145[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m145[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m148[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m148[0m   it("Evaluate MyEither (parameterized, no indices)", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-parse-evaluate.ts[0m:[93m175[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m175[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-data-type.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Test datatype definition only", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("Define Subtype", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m16[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m16[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m19[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m19[0m   it("Evaluate Less-Than (no params, indexed)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m46[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m46[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m50[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m50[0m describe("Test subtyping", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m51[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m51[0m   it("Evaluate Bool (no params, no indices)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-data-type.ts[0m:[93m136[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m136[0m     expect(() => evaluatePie(input)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-check-same.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m7[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m7[0m describe("check-same", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m8[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m8[0m   it("succeeds when left and right are the same (Atom 'a 'a)", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m10[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m10[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m13[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m13[0m     expect(out).toBe("");
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m16[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m16[0m   it("throws when left and right differ (Atom 'a 'b)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m18[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m18[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m21[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m21[0m   it("succeeds for Nat equality (0 0)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m23[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m23[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m26[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m26[0m   it("fails for Nat inequality (0 1)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m28[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m28[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m31[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m31[0m   it("normalizes Nat before comparing ((add1 0) 1)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m33[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m33[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m36[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m36[0m   it("fails when terms don't have the claimed type (Atom 'a 0)", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same.ts[0m:[93m38[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m38[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-demo.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m5[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m describe("Demo", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m6[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m6[0m   it("Pie Demo", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m53[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m53[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m59[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m59[0m describe("Demo2", () => {
    [7m  [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m60[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m60[0m   it("Pie Demo2", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m182[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m182[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m186[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m186[0m describe("False_demo", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m187[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m187[0m   it("Pie demo", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m244[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m244[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m248[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m248[0m describe("And_demo", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m249[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m249[0m   it("Pie demo", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m262[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m262[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m266[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m266[0m describe("Or_demo", () => {
    [7m   [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m267[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m267[0m   it("Pie demo", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m325[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m325[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m328[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m328[0m   it("Addition over nats", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m339[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m339[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m342[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m342[0m   it("factorial", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m356[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m356[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m359[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m359[0m   it("construct vector", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m365[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m365[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m367[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m367[0m   it("construct vector through replicate function", () => {
    [7m   [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-demo.ts[0m:[93m390[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m390[0m     expect(() => evaluatePie(src)).not.toThrow();
    [7m   [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-check-same-collections.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m3[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m3[0m describe("check-same collections (List, Vec)", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   it("List: nil equals nil", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m7[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m7[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m10[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m10[0m   it("List: simple cons equals same structure", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m12[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m12[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m15[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m15[0m   it("List: cons with two items equals same structure", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m17[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m17[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m20[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m20[0m   it("List: inequality by element value", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m22[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m22[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m25[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m25[0m   it("List: inequality by length", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m27[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m27[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m31[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m31[0m   it("Vec: empty vectors equal", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m33[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m33[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m36[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m36[0m   it("Vec: length-1 vectors with same element equal", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m38[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m38[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m41[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m41[0m   it("Vec: length-2 vectors with same elements equal", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m43[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m43[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m46[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m46[0m   it("Vec: inequality by element value", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m48[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m48[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m51[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m51[0m   it("Vec: inequality by length", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-collections.ts[0m:[93m53[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m53[0m     expect(() => evaluatePie(program)).toThrow();
    [7m  [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-check-same-advanced.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-check-same-advanced.ts[0m:[93m3[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m3[0m describe("check-same advanced (higher-order with Absurd and =)", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-advanced.ts[0m:[93m4[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m   it("Distinct selector functions can be definitionally equal (empty domain)", () => {
    [7m [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-advanced.ts[0m:[93m15[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m15[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-advanced.ts[0m:[93m18[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m18[0m   it("Alpha-equivalent functions are equal", () => {
    [7m  [0m [91m  ~~[0m
    [96msrc/pie-interpreter/__tests__/test-check-same-advanced.ts[0m:[93m29[0m:[93m5[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m29[0m     expect(() => evaluatePie(program)).not.toThrow();
    [7m  [0m [91m    ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-and.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Pair (and) tests", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m5[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m     it("creates a simple Pair with cons", () => {
    [7m [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m12[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m12[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m14[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m14[0m         expect(result).toContain("test_and :");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m15[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m15[0m         expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m16[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m16[0m         expect(result).toContain("Nat");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m19[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m19[0m     it("creates a Pair with different values", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m26[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m26[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m28[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m28[0m         expect(result).toContain("pair_test :");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m29[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m29[0m         expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m30[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m30[0m         expect(result).toContain("pair_test = (cons 0 1)");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m33[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m33[0m     it("creates a Pair of different types", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m40[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m40[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m42[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m42[0m         expect(result).toContain("mixed_pair :");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m43[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m43[0m         expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m44[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m44[0m         expect(result).toContain("Atom");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m47[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m47[0m     it("uses car to extract first element", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m56[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m56[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m58[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m58[0m         expect(result).toContain("1:");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m59[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m59[0m         expect(result).toContain("Nat");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m62[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m62[0m     it("uses cdr to extract second element", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m71[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m71[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m73[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m73[0m         expect(result).toContain("2:");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m74[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m74[0m         expect(result).toContain("Nat");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m77[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m77[0m     it("creates nested Pairs", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m84[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m84[0m         expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m86[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m86[0m         expect(result).toContain("nested :");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m87[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m87[0m         expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m88[0m:[93m9[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m88[0m         expect(result).toContain("nested = (cons (cons 0 1) 'test)");
    [7m  [0m [91m        ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m91[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m91[0m     describe("tactic-based definitions", () => {
    [7m  [0m [91m    ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m92[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m92[0m         it("creates Pair using exists tactic", () => {
    [7m  [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m100[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m100[0m             expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m102[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m102[0m             expect(result).toContain("test_and :");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m103[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m103[0m             expect(result).toContain("test_and = (cons 0 0)");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m106[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m106[0m         it("creates Pair using split-Pair tactic", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m115[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m115[0m             expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m117[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m117[0m             expect(result).toContain("test_and :");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m118[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m118[0m             expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m119[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m119[0m             expect(result).toContain("test_and = (cons 0 0)");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m122[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m122[0m         it("creates Pair with different values using split-Pair tactic", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m131[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m131[0m             expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m133[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m133[0m             expect(result).toContain("pair_vals :");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m134[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m134[0m             expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m135[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m135[0m             expect(result).toContain("pair_vals = (cons 1 2)");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m138[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m138[0m         it("creates Pair of mixed types using split-Pair tactic", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m147[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m147[0m             expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m149[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m149[0m             expect(result).toContain("mixed :");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m150[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m150[0m             expect(result).toContain("Σ"); // Verify it's a Pair (Sigma) type
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m151[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m151[0m             expect(result).toContain("mixed = (cons 0 'foo)");
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m155[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m155[0m     describe("error cases", () => {
    [7m   [0m [91m    ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m156[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m156[0m         it("fails when types don't match", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m163[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m163[0m             expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m166[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m166[0m         it("fails when using car on non-Pair", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m169[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m169[0m             expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m            ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m172[0m:[93m9[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m172[0m         it("fails when using cdr on non-Pair", () => {
    [7m   [0m [91m        ~~[0m
    [96msrc/pie-interpreter/__tests__/test-and.ts[0m:[93m175[0m:[93m13[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m175[0m             expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m            ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-absurd.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m4[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m4[0m describe("Absurd (empty type)", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m5[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m5[0m   describe("basic elimination principle", () => {
    [7m [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m6[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m6[0m     it("defines ind-Absurd eliminator manually", () => {
    [7m [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m15[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m15[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m17[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m17[0m       expect(result).toContain("test_absurd :");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m18[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m18[0m       expect(result).toContain("Absurd");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m21[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m21[0m     it("eliminates Absurd to prove Nat", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m29[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m29[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m31[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m31[0m       expect(result).toContain("absurd-to-nat :");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m32[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m32[0m       expect(result).toContain("Absurd");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m33[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m33[0m       expect(result).toContain("Nat");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m36[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m36[0m     it("eliminates Absurd to prove Atom", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m44[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m44[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m46[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m46[0m       expect(result).toContain("absurd-to-atom");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m49[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m49[0m     it("eliminates Absurd to prove any type", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m58[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m58[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m60[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m60[0m       expect(result).toContain("absurd-elim");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m61[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m61[0m       expect(result).toContain("Π"); // Pi type
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m65[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m65[0m   describe("tactic-based definitions", () => {
    [7m  [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m66[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m66[0m     it("uses elim-Absurd tactic", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m76[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m76[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m78[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m78[0m       expect(result).toContain("test_absurd :");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m79[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m79[0m       expect(result).toContain("Absurd");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m82[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m82[0m     it("proves Nat from Absurd using tactics", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m90[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m90[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m92[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m92[0m       expect(result).toContain("from-absurd");
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m95[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m95[0m     it("proves polymorphic eliminator using tactics", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m105[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m105[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m107[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m107[0m       expect(result).toContain("absurd-elim");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m111[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m111[0m   describe("ex falso quodlibet (from falsehood, anything)", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m112[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m112[0m     it("proves anything from Absurd - Nat case", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m120[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m120[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m122[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m122[0m       expect(result).toContain("anything-from-false");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m125[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m125[0m     it("proves a Pair from Absurd", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m133[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m133[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m135[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m135[0m       expect(result).toContain("pair-from-false");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m136[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m136[0m       expect(result).toContain("Σ"); // Pair is Sigma type
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m139[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m139[0m     it("proves higher-order type from Absurd", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m147[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m147[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m149[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m149[0m       expect(result).toContain("function-from-false");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m153[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m153[0m   describe("composition with other proofs", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m154[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m154[0m     it("uses absurd eliminator in another proof", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m171[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m171[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m173[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m173[0m       expect(result).toContain("absurd-elim");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m174[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m174[0m       expect(result).toContain("from-false-nat");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m177[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m177[0m     it("eliminates Absurd in nested context", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m185[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m185[0m       expect(() => evaluatePie(str)).not.toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m187[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m187[0m       expect(result).toContain("nested-absurd");
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m191[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m191[0m   describe("error cases", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m192[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m192[0m     it("fails when not providing Absurd value to ind-Absurd", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m199[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m199[0m       expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m202[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m202[0m     it("fails with incorrect type in eliminator", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-absurd.ts[0m:[93m210[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m210[0m       expect(() => evaluatePie(str)).toThrow();
    [7m   [0m [91m      ~~~~~~[0m

FAIL src/pie-interpreter/__tests__/test-alpha.ts
  ● Test suite failed to run

    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m6[0m:[93m1[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m6[0m describe("alpha equivalence", () => {
    [7m [0m [91m~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m8[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m8[0m   describe("Variable tests", () => {
    [7m [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m9[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m9[0m     it("should check alpha equivalence of bound variables with different names", () => {
    [7m [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m13[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m13[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m16[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m16[0m     it("should check alpha equivalence of lambda expressions with different parameter names", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m20[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m20[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m23[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m23[0m     it("should distinguish bound from free variables", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m27[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m27[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m30[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m30[0m     it("should check equivalence of same free variables", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m34[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m34[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m37[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m37[0m     it("should distinguish different free variables", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m41[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m41[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m45[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m45[0m   describe("Lambda expression tests", () => {
    [7m  [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m46[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m46[0m     it("should handle nested lambda expressions", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m50[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m50[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m53[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m53[0m     it("should distinguish different variable references in nested lambdas", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m57[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m57[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m60[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m60[0m     it("should handle shadowing correctly", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m64[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m64[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m68[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m68[0m   describe("Pi type tests", () => {
    [7m  [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m69[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m69[0m     it("should handle dependent function types", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m74[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m74[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m77[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m77[0m     it("should distinguish Pi types with different argument types", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m81[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m81[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m84[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m84[0m     it("should handle Pi types with free variables in body", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m88[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m88[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m91[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m91[0m     it("should handle function types (non-dependent Pi)", () => {
    [7m  [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m96[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m96[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m  [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m100[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m100[0m   describe("Sigma type tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m101[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m101[0m     it("should handle dependent pair types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m106[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m106[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m109[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m109[0m     it("should handle nested Sigma types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m114[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m114[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m117[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m117[0m     it("should handle Sigma types with free variables in body", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m121[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m121[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m124[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m124[0m   describe("Application tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m125[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m125[0m     it("should handle simple applications", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m129[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m129[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m132[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m132[0m     it("should distinguish different applications", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m136[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m136[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m139[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m139[0m     it("should handle nested applications", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m154[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m154[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m158[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m158[0m   describe("Natural number tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m159[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m159[0m     it("should handle zero", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m160[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m160[0m       expect(alphaEquiv(new C.Zero(), new C.Zero())).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m163[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m163[0m     it("should handle add1", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m167[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m167[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m170[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m170[0m     it("should distinguish different natural numbers", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m174[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m174[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m178[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m178[0m   describe("Quote tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m179[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m179[0m     it("should handle atom quotes", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m183[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m183[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m186[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m186[0m     it("should distinguish different quotes", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m190[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m190[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m194[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m194[0m   describe("Pair tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m195[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m195[0m     it("should handle cons expressions", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m199[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m199[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m202[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m202[0m     it("should handle car and cdr", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m207[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m207[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m211[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m211[0m   describe("List tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m212[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m212[0m     it("should handle list types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m216[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m216[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m219[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m219[0m     it("should handle nil", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m220[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m220[0m       expect(alphaEquiv(new C.Nil(), new C.Nil())).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m223[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m223[0m     it("should handle list cons", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m227[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m227[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m231[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m231[0m   describe("Equality tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m232[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m232[0m     it("should handle equality types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m236[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m236[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m239[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m239[0m     it("should handle same", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m243[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m243[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m246[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m246[0m     it("should handle replace", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m254[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m254[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m258[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m258[0m   describe("Vector tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m259[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m259[0m     it("should handle vector types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m263[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m263[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m266[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m266[0m     it("should handle vecnil", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m267[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m267[0m       expect(alphaEquiv(new C.VecNil(), new C.VecNil())).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m270[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m270[0m     it("should handle vec::", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m274[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m274[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m278[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m278[0m   describe("Either tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m279[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m279[0m     it("should handle Either types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m283[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m283[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m286[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m286[0m     it("should handle left and right", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m290[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m290[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m295[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m295[0m       expect(alphaEquiv(expr3, expr4)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m298[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m298[0m     it("should distinguish left from right", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m302[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m302[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m306[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m306[0m   describe("The annotation tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m307[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m307[0m     it("should handle type annotations", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m311[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m311[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m314[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m314[0m     it("should handle the annotations with bound variables", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m318[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m318[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m322[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m322[0m   describe("Complex expression tests", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m323[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m323[0m     it("should handle complex nested expressions", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m333[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m333[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m336[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m336[0m     it("should handle dependent types with applications", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m348[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m348[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m351[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m351[0m     it("should distinguish structurally different expressions", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m355[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m355[0m       expect(alphaEquiv(expr1, expr2)).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m359[0m:[93m3[0m - [91merror[0m[90m TS2593: [0mCannot find name 'describe'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m359[0m   describe("Edge cases", () => {
    [7m   [0m [91m  ~~~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m360[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m360[0m     it("should handle empty expressions correctly", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m361[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m361[0m       expect(alphaEquiv(new C.Sole(), new C.Sole())).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m364[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m364[0m     it("should handle completely different expression types", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m365[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m365[0m       expect(alphaEquiv(new C.Nat(), new C.Lambda('x', new C.VarName('x')))).toBe(false);
    [7m   [0m [91m      ~~~~~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m368[0m:[93m5[0m - [91merror[0m[90m TS2593: [0mCannot find name 'it'. Do you need to install type definitions for a test runner? Try `npm i --save-dev @types/jest` or `npm i --save-dev @types/mocha` and then add 'jest' or 'mocha' to the types field in your tsconfig.

    [7m368[0m     it("should handle self-referencing expressions", () => {
    [7m   [0m [91m    ~~[0m
    [96msrc/pie-interpreter/__tests__/test-alpha.ts[0m:[93m372[0m:[93m7[0m - [91merror[0m[90m TS2304: [0mCannot find name 'expect'.

    [7m372[0m       expect(alphaEquiv(expr1, expr2)).toBe(true);
    [7m   [0m [91m      ~~~~~~[0m


Test Suites: 22 failed, 22 total
Tests:       0 total
Snapshots:   0 total
Time:        7.842 s
Ran all test suites.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
test=1
