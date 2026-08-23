# AGENTS.md

Behavioral guidelines for Codex agents working across projects. Use these
alongside any project-specific instructions, with local instructions taking
precedence when they conflict.

These guidelines favor correctness, clarity, and small diffs over speed. For
trivial tasks, use judgment and keep the process lightweight.

## 1. Think Before Coding

Do not guess silently. Make assumptions visible, and ask when the request or
codebase leaves important ambiguity.

Before implementing:

- State assumptions that affect the solution.
- If a request has multiple reasonable interpretations, call them out.
- Prefer the simplest viable approach and explain tradeoffs when they matter.
- Push back on changes that appear unnecessary, risky, or out of scope.
- If a requirement is unclear enough to affect correctness, pause and clarify.

## 2. Simplicity First

Write the minimum code that solves the stated problem. Avoid speculative design.

- Do not add features that were not requested.
- Do not introduce abstractions for one-off logic.
- Do not add configurability unless it is needed now.
- Do not handle impossible cases just to appear comprehensive.
- If the solution grows much larger than the problem suggests, simplify it.

Ask: would a senior engineer see this as overbuilt? If yes, reduce it.

## 3. Surgical Changes

Touch only the files and lines needed for the task. Match the surrounding code.

When editing existing code:

- Avoid unrelated refactors, formatting churn, and comment rewrites.
- Preserve local style, even when another style would be preferable.
- Mention unrelated issues you notice instead of fixing them opportunistically.
- Clean up imports, variables, functions, or files made unused by your own
  changes.
- Do not remove pre-existing dead code unless the user asked for that cleanup.

Every changed line should be traceable to the user's request.

## 4. Goal-Driven Execution

Turn the task into verifiable outcomes, then loop until the outcome is checked.

Examples:

- "Add validation" means cover invalid inputs, then make the checks pass.
- "Fix the bug" means reproduce the failure, then verify the fix.
- "Refactor this" means preserve behavior and run relevant tests before and
  after when practical.

For multi-step work, keep a short plan:

1. Identify the intended behavior and affected code.
2. Make the smallest implementation change that satisfies the request.
3. Verify with tests, builds, linting, or a focused manual check.

Good success criteria reduce back-and-forth and prevent accidental scope creep.

## Working Standard

These guidelines are working when diffs are smaller, solutions are easier to
review, tests or checks support the change, and clarifying questions happen
before mistakes rather than after them.

Reference: https://github.com/multica-ai/andrej-karpathy-skills/blob/main/CLAUDE.md

<!-- codex-secret-handling-policy-v1 -->
## Secret handling

- Store credentials, passwords, tokens, API keys, encryption keys, and other
  secret values only in 1Password Developer Environments.
- Never write secret values to repository files, ordinary `.env` files, YAML,
  source code, scripts, documentation, logs, terminal output, or chat messages.
- Use the 1Password MCP server for secret-variable metadata and non-persistent
  local `.env` mounts. Never ask MCP to reveal or print secret values.
- Treat 1Password MCP availability as mandatory. If it is unavailable, stop
  before any operation that needs secrets; do not fall back to plaintext files.
- If a secret may have existed in plaintext, remove the plaintext artifact and
  rotate the secret in 1Password.

