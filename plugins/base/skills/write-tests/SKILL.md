---
name: write-tests
description: Use when the user types /write-tests <path> or asks to write tests for a specific source file.
argument-hint: <path to source file>
---

# Write tests for a file

Target: `$ARGUMENTS`

Stop and say why if the path is empty, does not exist, is outside the project, is generated code, or is itself a test.

**Never change source code.** Only test files (and, after a yes from the user, a first-time test setup). Write the tests right away, without asking to approve the case list.

## 1. Read

The target, what it imports, who uses it, the nearest `CLAUDE.md`, any existing tests for it, and the nearest similar test to copy its style. Extend an existing test file; do not duplicate its cases.

## 2. Choose cases

Test behavior through the public interface, not implementation details. Cover the success path, each error branch, boundary values, and access rules (another user's data). Take expected values from the intended behavior (doc comments, validation rules, types, specs in the repo), not from whatever the code returns now. Skip files with no behavior (modules, types, re-exports, constants without invariants) and say so.

## 3. Write

Take the framework, file location, naming and helpers from the project: its `CLAUDE.md`, `package.json` (or the equivalent manifest), test config and existing tests. In a monorepo use the ones of the package that owns the target.

- Unit test for logic in isolation; replace external dependencies with test doubles.
- Integration or e2e test for entry points (HTTP handlers, app setup), if the project has that level. A change in API behavior needs one.
- UI: query by role and label, as a user would; mock at the network boundary.

If the project has no test setup, say what you would install and ask before installing anything. On a no, stop.

## 4. Run

Run the new tests with the project's own commands, then its lint if the tests could affect it.

A failing test is either a wrong test (fix it) or a bug in the code. For a bug: keep the test failing, do not weaken the assertion or skip it, and report it. For each test that passed on the first run, check it can fail: it must assert something that would differ if the behavior broke.

## 5. Report

Test files written, cases covered, the command and its real result, bugs found (expected vs actual, `file:line`), and what was left untested and why. If something could not run (no database, no Docker), say so. Do not commit.
