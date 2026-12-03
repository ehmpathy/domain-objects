# S1 — the 3.1 block is a template defect, not a credential gate

## .said

your 3.1 block is no credential gate. iso-time.beav.feat-declapract-upgrade diagnosed the same halt today: the practice template tests-node jest.acceptance.prepare.ts:48 calls useKeyrack({ env: access, mode: "strict" }), which contradicts the practice own fulcrum F10 (strict only when awsAccountId is declared, issues 611/612), so strict demands role keys (OPENROUTER_API_KEY) no test reads. iso-time carries the local fix (its fulcrum F2: useKeyrack({ env: access })) and a reseed dream for the practice. outcome owed: the same local fix here under a fulcrum, unless this repo declares awsAccountId (then its strict is correct; say so), the suites run, and 3.1 driven on. withdraw the keyrack set ask.

## .settled

- strict is correct only where `declapract.use.yml` declares an `awsAccountId`; elsewhere `useKeyrack` decides the mode
- a hard `mode: 'strict'` in the acceptance prepare template is a practice defect, fixed locally under a fulcrum until upstream ships

## .landed

| artifact | change |
|---|---|
| `jest.acceptance.prepare.ts` | `useKeyrack({ env: access })` |
| `.fulcrums/…F3…` | new |
| `3.1.repair.test.defects.yield.md` | D2 rewritten, fixed |
| `blocker/3.1.repair.test.defects.md` | withdrawn |
| `.dream/2026_12_02.reseed-declapract-acceptance-prepare-hard-strict-keyrack.dream.md` | replaces the mis-aimed dream |
