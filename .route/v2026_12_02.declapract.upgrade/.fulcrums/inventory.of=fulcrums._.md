# inventory.of=fulcrums

| case | title | rework | status | confidence |
|---|---|---|---|---|
| F1-acceptance-proof-via-ci | local acceptance blocked by a keyrack test key; prove the suites in ci instead | clean | moot — the halt was a template defect, fixed by F3 | 85% |
| F2-provision-import-via-relative-src | provision imports `'../../src'`, not `@/src` nor a self-link | clean | best-guessed | 90% |
| F3-acceptance-keyrack-mode-from-useKeyrack | acceptance prepare calls `useKeyrack({ env: access })`, not hard strict | clean | taken, proven green | 92% |
