# F1 — acceptance proof via ci

## .the fork

local acceptance halts at `keyrack.source({ env: 'test', mode: 'strict' })`: `ehmpathy.test.OPENROUTER_API_KEY` absent. options:

- (a) halt the route until a human fills the key: `rhx keyrack set --owner ehmpath --key OPENROUTER_API_KEY --env test --vault os.secure`
- (b) drive on; prove the two acceptance suites in ci, where `useKeyrack` returns under `CI` and never sources keyrack
- (c) edit `.agent/keyrack.yml` or the pract fixture `useKeyrack` to dodge the key — a workaround; the fixture is pract-managed and the next upgrade reverts it

## .taken

(b). the suites under test do not read the key; the key reaches this repo only through the mechanic role manifest's `env.test` entry (present since at least rhachet-roles-ehmpathy v1.43.0). ci exercises the same suites with the same `LOCALLY=true` in-process mode, both in `test-acceptance-locally` and `test-shards-acceptance`.

## .rework

clean. if the human prefers (a), one `keyrack set`, then rerun `rhx git.repo.test --what acceptance --against local --env test --mode apply`. no code depends on the choice.

## .confidence — 85%, why not higher

ci proof covers the suites, not the local dev path: until the key is filled, every local acceptance run on this repo halts. that local gap is real, and it is upstream's to fix (dream caught).

## .where

`jest.acceptance.prepare.ts` → `src/.test/useKeyrack.ts:262` → `.agent/repo=ehmpathy/role=mechanic/keyrack.yml` (`env.test: [OPENROUTER_API_KEY]`)

## .verdict

moot. the fork rested on a false premise — that strict was forced by aws auth and the key was a real need. this repo declares no `awsAccountId`; the strict came from a hard `mode: 'strict'` in the practice template. F3 fixed it locally; acceptance ran green (54 passed). no fill owed.

## .verdict, prior

overruled by the route's gate. stone 3.1 review `has-all-tests-passed-dynamic` declares a grain that cannot run for an absent credential a BLOCKER, zero exceptions. option (a) is owed: the stone halts with the `keyrack set` ask. ci acceptance remains a second witness in 3.3, not a substitute.
