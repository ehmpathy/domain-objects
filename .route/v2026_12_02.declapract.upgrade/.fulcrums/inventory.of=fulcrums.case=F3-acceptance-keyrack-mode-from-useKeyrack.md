# F3 — acceptance keyrack mode decided by useKeyrack

## .the fork

the practice template `jest.acceptance.prepare.ts` calls `useKeyrack({ env: access, mode: 'strict' })`. that hard strict contradicts the practice's own rule (its fulcrum F10, issues 611/612): strict only when `declapract.use.yml` declares an `awsAccountId`. options:

- (a) keep the template line; a human fills a role key no suite reads
- (b) drop the explicit mode: `useKeyrack({ env: access })`, so `useKeyrack` picks strict under aws auth, lenient else
- (c) wait for the practice fix upstream

## .taken

(b). this repo declares no `awsAccountId` (`declapract.use.yml` has only `organizationName`, `projectName`, `reviewers.users`), so `isAwsAuthDeclared` → false and lenient is the practice's intended mode. same local fix as iso-time (`beav/feat-declapract-upgrade`, its fulcrum F2).

## .rework

clean. one line in `jest.acceptance.prepare.ts`; the next upgrade overwrites it with whatever the practice ships, which is the intent once upstream lands.

## .confidence — 92%, why not higher

the local copy diverges from the template until upstream fixes it; a future upgrade that still ships hard strict re-breaks it (dream caught).

## .where

`jest.acceptance.prepare.ts` — the `useKeyrack` call

## .verdict

taken; proven — acceptance 2 suites, 54 passed; types, format, lint green.
