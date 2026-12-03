# F2 — provision import via relative src

## .the fork

the pract writes `from 'domain-objects'`, which cannot be found (no `exports` field for node16 self-reference). options:

- (a) `from '../../src'` — what main had, what the 2026-11-18 route restored
- (b) `from '@/src'` — the repo's new alias convention
- (c) add `"domain-objects": "link:."` — a self-link via `main`, which needs a built `dist` before `test:types`

## .taken

(a). proven: types, format, lint green. it needs no path alias in the tool that runs the wish (declastruct via tsx), and no build before type checks.

## .rework

clean. one import line in `provision/github.repo/resources.ts`.

## .confidence — 90%, why not higher

(b) matches the new convention and may also work; it was not tried, since (a) is the extant, proven form and depends on fewer resolvers.

## .where

`provision/github.repo/resources.ts:17-18`

## .verdict

taken; awaits review.
