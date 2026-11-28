# 0001. Keep Next.js and Material UI

- Status: Accepted
- Date: 2026-11-28

## Context

The conventions prefer TanStack Start and shadcn/ui. Finn is an archived hackathon prototype built on Next.js 14 and Material UI 5.

## Decision

Keep Next.js 14, React 18, and Material UI 5, and only align tooling, configuration, and documentation with the conventions. Migrating the framework or UI library was rejected because it would rewrite the whole app for no product gain.

## Consequences

Dependency updates stay within the current major versions. Moving to Next.js 15 or React 19 needs its own decision and code changes.
