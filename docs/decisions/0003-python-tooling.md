# 0003. Python Tooling

- Status: Accepted
- Date: 2026-11-28

## Context

The server had no linter, formatter, or type checker, and no pinned Python version.

## Decision

Add Ruff and ty as a `dev` dependency group in [`src/server/pyproject.toml`](../../src/server/pyproject.toml) and pin Python 3.12 in `src/server/.python-version` to match the Docker images.

## Consequences

`just check` reports existing lint and type errors in the server scripts until they are fixed.
