# LUKSO-LLM-Coding-Starterkit

Drop-in context that turns AI coding assistants (Claude Code, OpenAI Codex, and
any tool that reads `AGENTS.md`) into a competent LUKSO engineer in any repo.

It ships stable, portable LUKSO knowledge (network parameters, LSP standards,
developer tooling, core contract addresses, source priority, and claims to
verify) plus a small set of general engineering conventions. Volatile facts
(programs, grants, migration status, counts, prices) are intentionally left out
and flagged as "verify live", so the kit does not go stale.

## What's inside

| File | Purpose |
|------|---------|
| `AGENTS.md` | The canonical baseline: general engineering conventions + LUKSO expert context. Codex reads this natively; Claude reads it via the import in `CLAUDE.md`. |
| `CLAUDE.md` | Thin entry point for Claude Code. Imports `AGENTS.md` and leaves a spot for your project-specific rules. |
| `LUKSO_CONTEXT.md` | The extended LUKSO reference: concepts, full LSP cheat sheet, tooling, ecosystem projects, example phrasings, and source URLs. Read on demand. |

## How it works

- **Codex** discovers `AGENTS.md` automatically (repo root, walking up to the git
  root) and merges it with any other `AGENTS.md` files.
- **Claude Code** reads `CLAUDE.md`, which `@`-imports `AGENTS.md`, so the same
  context loads for both tools from a single source.

## Install

### Option A: per repo (committed, shareable with your team)

Copy the three files into the root of your project:

```bash
cp AGENTS.md CLAUDE.md LUKSO_CONTEXT.md /path/to/your/repo/
```

Then add your project's own rules under the `## This repo` section of
`CLAUDE.md`. They take precedence over the generic baseline.

### Option B: global (every repo on your machine, not committed)

Make the kit apply everywhere for both tools:

```bash
# Codex reads this globally in every repo
cp AGENTS.md ~/.codex/AGENTS.md

# Claude Code global memory that imports the same file
printf '# Global memory\n\n@~/.codex/AGENTS.md\n' > ~/.claude/CLAUDE.md
```

You can combine both: global as a baseline, plus a committed copy in the repos
you want the context version-controlled and shared in.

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

No license file yet. Add one (for example MIT) before sharing widely if you want
to allow reuse.
