<!-- markdownlint-configure-file { "MD013": { "tables": false } } -->

# LUKSO-LLM-Coding-Starterkit

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Works with Claude Code + Codex](https://img.shields.io/badge/works%20with-Claude%20Code%20%2B%20Codex-8A63D2.svg)](ORCHESTRATION.md)

Drop-in context that turns AI coding assistants (Claude Code, OpenAI Codex, and
any tool that reads `AGENTS.md`) into a competent LUKSO engineer in any repo.

It ships stable, portable LUKSO knowledge (network parameters, LSP standards,
developer tooling, core contract addresses, source priority, and claims to
verify), a small set of general engineering conventions, and guidance for
working across **both engines and multiple model tiers** efficiently. Volatile
facts (programs, grants, migration status, counts, prices) are intentionally
left out and flagged as "verify live", so the kit does not go stale.

## What's inside

| File | Purpose |
| ------ | --------- |
| `AGENTS.md` | The canonical baseline: general engineering conventions + concise LUKSO expert context + a short orchestration section. Codex reads this natively; Claude reads it via the import in `CLAUDE.md`. |
| `CLAUDE.md` | Thin entry point for Claude Code. Imports the shared rules from `AGENTS.md`; keep only Claude-specific overrides here. |
| `LUKSO_CONTEXT.md` | The extended LUKSO reference: concepts, full LSP cheat sheet, tooling, ecosystem projects, example phrasings, and source URLs. Read on demand. |
| `ORCHESTRATION.md` | How to combine Claude Code with GPT-5.6 Sol, Terra, and Luna; choose reasoning effort; and cross-check important work without wasting quota. |
| `scripts/claude-review.sh` | Reliable read-only Claude hand-off for Codex-led work, with CLI and authentication preflight checks. |
| `LICENSE` | MIT — use, modify, and redistribute freely. |

## How it works

- **Codex** discovers `AGENTS.md` automatically (repo root, walking up to the git
  root) and merges it with any other `AGENTS.md` files.
- **Claude Code** reads `CLAUDE.md`, which `@`-imports `AGENTS.md`, so the same
  context loads for both tools from a single source.
- `AGENTS.md` points to `LUKSO_CONTEXT.md` and `ORCHESTRATION.md` for depth, read
  on demand.

## Multi-model, multi-tool orchestration

The kit doesn't just carry facts — it tells an assistant how to *work*. For
substantial tasks, both providers collaborate regardless of the entrypoint. Sol
orchestrates Codex-led work; Fable orchestrates Claude-led work. In short
(`ORCHESTRATION.md` has the full playbook):

- **Verify the active catalog first.** Check both CLI versions, authentication,
  and the compact filtered Codex catalog from `ORCHESTRATION.md`; installation
  alone does not prove model access. Do not ingest the raw catalog.
- **Route GPT-5.6 by task:** Luna (`gpt-5.6-luna`) for clear, repeatable,
  low-risk work; Terra (`gpt-5.6-terra`) for normal implementation and tests;
  Sol (`gpt-5.6-sol`) for complex planning, security, architecture, and final
  judgement. Reverify when a newer family ships.
- **Match reasoning to responsibility.** Use `low`/`medium` for scoped support,
  Sol/Fable at high effort for substantial orchestration, and `xhigh` for
  critical judgement. Reserve `max` for exceptional single-agent problems and
  `ultra` for bounded top-level work that genuinely benefits from automatic
  subagents. Never make `ultra` a global default.
- **Use both providers from either entrypoint.** The Sol/Fable orchestrator gives
  the opposite provider at least one meaningful worker or review task, then
  integrates the result. Independent cross-provider review is required for
  every substantial task and strengthened for contracts, permissions, funds,
  security, data-loss risk, and costly architecture.
- **Keep hand-offs focused and safe:** pass a minimal diff or evidence bundle,
  remove secrets, cap fan-out, prevent overlapping writes, and escalate only one
  model or effort lever at a time.
- **Use the checked Claude hand-off from Codex:** run `claude-review` (global
  install) or `./scripts/claude-review.sh` (repo-local) for a read-only Opus
  review. It detects missing authentication before the paid model call and
  reports Claude failures directly instead of silently treating the review as
  complete.

## Install

### Option A: per repo (committed, shareable with your team)

Copy the context files into the root of your project:

```bash
cp AGENTS.md CLAUDE.md LUKSO_CONTEXT.md ORCHESTRATION.md /path/to/your/repo/
```

Then replace the `## This repo` section in `AGENTS.md` with the project's stack,
conventions, gotchas, and build/test commands. Claude receives the same section
through its import, so the rules need to be maintained only once.

### Option B: global (every repo on your machine, not committed)

Make the baseline apply everywhere for both tools:

```bash
mkdir -p ~/.codex ~/.claude

# Codex reads this globally in every repo
cp AGENTS.md ~/.codex/AGENTS.md

# Add the shared import without replacing existing Claude instructions
touch ~/.claude/CLAUDE.md
rg -qxF '@~/.codex/AGENTS.md' ~/.claude/CLAUDE.md || \
  printf '\n@~/.codex/AGENTS.md\n' >> ~/.claude/CLAUDE.md
```

`AGENTS.md` is the self-contained baseline. `LUKSO_CONTEXT.md` and
`ORCHESTRATION.md` are extended references best kept in a repo checkout (or copied
alongside `AGENTS.md`) so the "read on demand" pointers resolve. You can combine
both options: global as a baseline, plus a committed copy in the repos you want
version-controlled and shared.

Install the Codex-to-Claude review helper on your `PATH`:

```bash
mkdir -p ~/.local/bin
chmod +x scripts/claude-review.sh
ln -sf "$(pwd)/scripts/claude-review.sh" ~/.local/bin/claude-review
claude-review "Read README.md and confirm the review hand-off works. Do not edit."
```

If `~/.local/bin` is not already on `PATH`, add it to your shell configuration
before running `claude-review`.

## Customizing

- Put shared stack, conventions, gotchas, and build/test commands under
  `## This repo` in `AGENTS.md`. Put only Claude-specific overrides in
  `CLAUDE.md`.
- Keep the LUKSO facts current by trusting live sources over this kit. The
  source priority is listed at the top of `AGENTS.md` and `LUKSO_CONTEXT.md`.

## Important

This kit is a baseline, not a source of truth. LUKSO facts can change. Always
verify anything time-sensitive against live sources before publishing:

1. <https://lukso.network>
2. <https://docs.lukso.tech>
3. <https://github.com/lukso-network>

## License

Released under the [MIT License](LICENSE) — you're free to use, modify, and
redistribute it, including commercially. Attribution is appreciated but not
required.
