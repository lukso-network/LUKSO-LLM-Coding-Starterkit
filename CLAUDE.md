# CLAUDE.md

Baseline for AI coding assistants (Claude Code, Codex, and similar) in this repo.

The portable convention plus LUKSO expert context lives in `AGENTS.md` (read
natively by Codex, imported below for Claude) and `LUKSO_CONTEXT.md` (the
extended LUKSO reference, read on demand). Read `LUKSO_CONTEXT.md` before writing
or reviewing LUKSO-specific code, copy, or metadata. `ORCHESTRATION.md` covers
how to work across both engines (Claude Code + Codex) and route across model
tiers efficiently — read it before planning a multi-step task.

@AGENTS.md

## This repo

This repository **is** the starter kit — the Markdown files above are the
product, not scaffolding around it. There's no build, test, or app to run;
"changes" are edits to the context files themselves. When editing them:

- Keep `AGENTS.md` portable and generic (safe to copy into any repo); put
  anything LUKSO-deep in `LUKSO_CONTEXT.md`.
- Follow the source priority and "verify live" rules in `AGENTS.md` for any
  LUKSO fact, and don't hardcode volatile facts (counts, prices, grant status).

<!-- Downstream users: replace this section with YOUR project's rules — stack,
     conventions, gotchas, build/test commands. They take precedence over the
     generic baseline above. -->
