# 0002. Pin @types/minimatch

- Status: Accepted
- Date: 2026-11-28

## Context

`next-pwa` pulls in `@types/glob`, which depends on `@types/minimatch`. Version 6 is an empty stub, so the Next.js type check failed with "Cannot find type definition file for 'minimatch'".

## Decision

Override `@types/minimatch` to `5.1.2` in [`src/app/package.json`](../../src/app/package.json). Setting `types` in `tsconfig.json` was also possible but would hide other implicit type libraries.

## Consequences

Remove the override when `next-pwa` no longer depends on `@types/glob`.
