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
|------|---------|
| `AGENTS.md` | The canonical baseline: general engineering conventions + concise LUKSO expert context + a short orchestration section. Codex reads this natively; Claude reads it via the import in `CLAUDE.md`. |
| `CLAUDE.md` | Thin entry point for Claude Code. Imports `AGENTS.md` and leaves a spot for your project-specific rules. |
| `LUKSO_CONTEXT.md` | The extended LUKSO reference: concepts, full LSP cheat sheet, tooling, ecosystem projects, example phrasings, and source URLs. Read on demand. |
| `ORCHESTRATION.md` | How to use both Claude Code and the Codex CLI together, route work across model tiers (Fable 5 / Opus / Sonnet) at their latest versions, and stay token-efficient without lowering quality. |
| `LICENSE` | MIT — use, modify, and redistribute freely. |

## How it works

- **Codex** discovers `AGENTS.md` automatically (repo root, walking up to the git
  root) and merges it with any other `AGENTS.md` files.
- **Claude Code** reads `CLAUDE.md`, which `@`-imports `AGENTS.md`, so the same
  context loads for both tools from a single source.
- `AGENTS.md` points to `LUKSO_CONTEXT.md` and `ORCHESTRATION.md` for depth, read
  on demand.

## Multi-model, multi-tool orchestration

The kit doesn't just carry facts — it tells an assistant how to *work*. When both
engines are available, use both; and route each subtask to the model tier that
earns its cost. In short (`ORCHESTRATION.md` has the full playbook):

- **Always the newest version, never a pinned old one** — today Claude Fable 5 /
  Opus 4.8 / Sonnet 5 and Codex GPT-5.5, adopting newer releases (GPT-5.6, a
  future Opus, …) automatically as they ship.
- **Use both engines when both are installed** (`command -v claude`,
  `command -v codex`). Drive with the one you're in; reach for the other as an
  independent second engine for hard bugs, cross-checks, and parallel work.
  `codex exec "<prompt>"` is the portable headless hand-off (run Codex on
  `gpt-5.5` at high reasoning, xhigh for the hardest work); `codex review` is a
  ready-made review pass. Both engines read `AGENTS.md`, so context carries over.
- **Fable 5 orchestrates** (`claude-fable-5`) — planning, hardest reasoning, final
  call — and delegates the volume to **Sonnet 5** (most implementation, plus
  mechanical bulk work at low effort) and **Opus 4.8** (architecture / tricky
  bugs / adversarial review).
- **Token-efficient by design:** scout cheap and delegate heavy, match each
  subtask to the cheapest tier that does it well, dial `effort` down on
  mechanical stages, and spend premium tiers only where they change the outcome.

## Install

### Option A: per repo (committed, shareable with your team)

Copy the context files into the root of your project:

```bash
cp AGENTS.md CLAUDE.md LUKSO_CONTEXT.md ORCHESTRATION.md /path/to/your/repo/
```

Then add your project's own rules under the `## This repo` section of
`CLAUDE.md`. They take precedence over the generic baseline.

### Option B: global (every repo on your machine, not committed)

Make the baseline apply everywhere for both tools:

```bash
# Codex reads this globally in every repo
cp AGENTS.md ~/.codex/AGENTS.md

# Claude Code global memory that imports the same file
printf '# Global memory\n\n@~/.codex/AGENTS.md\n' > ~/.claude/CLAUDE.md
```

`AGENTS.md` is the self-contained baseline. `LUKSO_CONTEXT.md` and
`ORCHESTRATION.md` are extended references best kept in a repo checkout (or copied
alongside `AGENTS.md`) so the "read on demand" pointers resolve. You can combine
both options: global as a baseline, plus a committed copy in the repos you want
version-controlled and shared.

## Customizing

- Put stack, conventions, gotchas, and build/test commands under `## This repo`
  in `CLAUDE.md` (or in a project `AGENTS.md`).
- Keep the LUKSO facts current by trusting live sources over this kit. The
  source priority is listed at the top of `AGENTS.md` and `LUKSO_CONTEXT.md`.

## Important

This kit is a baseline, not a source of truth. LUKSO facts can change. Always
verify anything time-sensitive against live sources before publishing:

1. https://lukso.network
2. https://docs.lukso.tech
3. https://github.com/lukso-network

## License

Released under the [MIT License](LICENSE) — you're free to use, modify, and
redistribute it, including commercially. Attribution is appreciated but not
required.
