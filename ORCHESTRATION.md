# ORCHESTRATION.md

How AI coding assistants should use **both engines they have** — Claude Code and
the OpenAI Codex CLI — and route work across model tiers so the result is as good
as possible while staying efficient with tokens.

This file is portable and tool-agnostic. It is loaded automatically for Codex
(via `AGENTS.md`) and for Claude Code (via the import in `CLAUDE.md`), and it is
safe to copy into any repo. Everything here is a **default**; a per-repo
`CLAUDE.md` / `AGENTS.md` rule wins over anything below, and the human always
wins over both.

## The principle

Use every capable engine and model tier that is actually available, and put each
one where it earns its cost:

- **Always use the newest version of each model — never pin a superseded one.**
  When a newer version ships, adopt it automatically. Today that means Claude
  **Fable 5 / Opus 4.8 / Sonnet 5** and, for Codex, **GPT-5.5**. When OpenAI
  ships **GPT-5.6 Sol / Terra** or newer, verify the exact model IDs live and
  move to them. Don't hardcode yourself to an old release.
- **Opposite-engine review catches more bugs.** The review engine should be the
  opposite provider from the one that performed the work: if Claude/Opus
  implements, Codex reviews; if GPT/Codex implements, Opus reviews.
- **Right-size every subtask.** Don't run an architecture decision on a fast pass,
  and don't burn premium reasoning on a rename.
- **Spend tokens where they change the outcome.** Premium reasoning on the 20%
  of the work that is genuinely hard; the cheaper tier on the bulk.

Being token-efficient is *not* "use the weakest model for everything." It is
"never pay for capability a subtask doesn't need, and never skimp on capability
a subtask does need."

## Step 0 — detect what's available (do this before routing)

Both tools may not be installed everywhere this kit is copied. Check, then adapt.

```sh
command -v claude   # Claude Code CLI present?
command -v codex    # OpenAI Codex CLI present?
```

- **Both present** → orchestrate across engines (below). Prefer whichever tool
  you are *running inside* as the driver, but use the other engine whenever the
  task is non-trivial, risky, or benefits from independent judgement.
- **Only one present** → use it, and route across that engine's model tiers.
  Note in your reply that the second engine was unavailable, so the human knows
  the cross-check step was skipped.
- **Inside Claude Code, is the Codex plugin installed?** If `/codex` skills or a
  `codex`-rescue subagent exist, use those to hand work to Codex. If not, call
  `codex exec` over the shell (see "Using both engines"). Either path works.

Both engines read `AGENTS.md`, so a hand-off inherits the same LUKSO context and
conventions — you are not re-explaining the project when you switch engines.

### Entrypoint-neutral rule

Starting in Claude Code or starting in Codex must lead to the same quality bar.
The active tool is the driver, not the whole workflow. For non-trivial code
changes, user-facing behavior, architecture, hard bugs, security-sensitive
paths, frontend UX, or final review of important work, involve both engines:

- If Claude is driving, use Codex for an independent implementation slice,
  diagnosis, or adversarial review.
- If Codex is driving, use Claude for an independent implementation slice,
  frontend/UX judgement, or adversarial review.
- For trivial answers, tiny mechanical edits, or read-only lookups where a
  second engine would only duplicate work, one engine is enough. Say when the
  second engine was skipped because it was unnecessary or unavailable.

## Model routing

Model identifiers, in case you set them explicitly — **use the latest available;
these are today's newest and should be bumped as newer versions ship:**
Claude `claude-fable-5`, `claude-opus-4-8`, `claude-sonnet-5`; Codex `gpt-5.5`.
When OpenAI releases GPT-5.6 Sol / Terra, verify the exact CLI/API slugs before
using them in commands or config.
Relative Claude cost per token runs **Fable 5 > Opus 4.8 > Sonnet 5** — verify
current pricing at `https://platform.claude.com/docs/en/about-claude/pricing`
before making a cost claim; do not hardcode dollar figures into docs.

| Tier | Model | Use it for | Keep it off |
|------|-------|-----------|-------------|
| **Orchestrator** | **Fable 5** (`claude-fable-5`) now; **GPT-5.6 Sol** once available and verified | Planning and decomposing the task, the hardest long-horizon reasoning, routing work, and the final go/no-go judgement. | Voluminous implementation or mechanical edits. |
| **Default coding worker** | **Opus 4.8** (`claude-opus-4-8`) or the strongest verified **GPT-5.6 Terra / Sol** worker depending on the task | Most real implementation, refactors, tests, tricky bug fixes, and code decisions. Use Claude for frontend design and UX work unless the user explicitly asks otherwise. | Low-value bulk edits that Sonnet can do cheaply. |
| **Low-effort bulk worker** | **Sonnet 5** (`claude-sonnet-5`) | Mechanical renames, formatting, broad read/extract passes, simple repetitive edits, and other low-risk bulk work at low effort. | Architecture, default implementation, final judgement, or adversarial review of important changes. |
| **Second engine / reviewer** | The opposite engine from the implementer | Independent adversarial review, missed tests, regressions, risky assumptions, and hard cross-checks. If GPT/Codex implemented, use Opus; if Claude/Opus implemented, use Codex. | Reviewing its own work or agreeing with the implementer by default. |

The user's intent for a full workflow: **Fable 5 orchestrates now**; **GPT-5.6
Sol** can become orchestrator once it is available and verified. Real coding
defaults to Opus 4.8 or the strongest verified GPT worker for the task. Sonnet 5
is only for low-effort bulk work. The final review always crosses providers.

### How to set the model per unit of work

- **Main / driver model:** `/model` in Claude Code (or `claude --model <id>`).
  `/fast` toggles Fast mode on Opus 4.8/4.7.
- **Per subagent (Agent tool):** pass `model: sonnet | opus | fable`.
- **Per workflow stage:** in a Workflow script, `agent(prompt, { model, effort })`.
  `effort: 'low' | 'medium' | 'high' | 'xhigh' | 'max'` is the second big lever —
  low for cheap mechanical stages, high/max only for the hardest verify or judge
  stage.
- **Codex model + effort:** the newest GPT at high (or xhigh) reasoning. Set the
  default once in `~/.codex/config.toml`:

  ```toml
  model = "gpt-5.5"                 # bump to gpt-5.6+ as newer releases ship
  model_reasoning_effort = "high"   # xhigh for the hardest cross-checks
  ```

  Or override per call: `codex exec -m gpt-5.5 -c model_reasoning_effort="xhigh" "..."`.

## Token efficiency (without making the result worse)

1. **Scout cheap, delegate heavy.** Do quick inline scouting to find the work,
   then hand the voluminous reading/writing to a right-sized subagent. Don't
   pull whole files into the orchestrator's context when a summary will do.
2. **Route by difficulty, not by habit.** Match each subtask to the cheapest tier
   that can do it well (routing table above). Escalate a step, don't escalate the
   whole task.
3. **Turn effort down only for mechanical stages.** Use Sonnet 5 at low effort
   for renames, bulk edits, wide reads, and simple extraction. Do not use Sonnet
   as the default implementation engine.
4. **Use the opposite engine for review.** Run Codex and Claude on independent
   slices when parallelism helps; for review, always cross providers so the
   reviewer has a different model family and failure mode from the implementer.
5. **Hand off compact data, not prose dumps.** When a subagent returns findings,
   have it return structured, minimal results (a schema, a list, a diff) so the
   orchestrator's context stays lean and cache-friendly.
6. **One well-scoped fan-out beats many chatty round-trips.** Decide the shape,
   fan out once, synthesize — rather than dribbling context back and forth.
7. **Keep the orchestrator's context lean.** It plans and decides; it should not
   accumulate every raw file the workers read.

None of these lower quality — they move tokens off the premium tier and onto work
that doesn't need it, and they keep the expensive reasoning focused.

## Using both engines together (Codex + Claude Code)

Both engines can be invoked headlessly, so the orchestration works no matter
which tool the human started from.

From **Claude Code**, call Codex as the second engine. Use the latest GPT
(`gpt-5.5` today) at high — or xhigh for the hardest work — reasoning:

```sh
# One-shot task, headless (alias: `codex e`). Reads AGENTS.md for context.
codex exec -c model_reasoning_effort="high" "Independently implement X in <file>."

# Hardest cross-checks / diagnoses: crank reasoning to xhigh.
codex exec -c model_reasoning_effort="xhigh" "Diagnose the root cause of this bug."

# Pipe context in via stdin; the prompt is appended as a <stdin> block.
cat failing_test.log | codex exec -c model_reasoning_effort="xhigh" "Diagnose this."

# Pin the model explicitly (use the newest GPT available).
codex exec -m gpt-5.5 "..."

# Headless code review of the current repo.
codex review          # or: codex exec review
```

From **Codex**, call Claude as the second engine. Use Opus for adversarial
review or real implementation, and Fable for orchestration-level judgement when
available:

```sh
# Independent Claude review from a Codex-led task.
claude -p --model claude-opus-4-8 --effort high \
  "Review this change for bugs, regressions, missed tests, and weak assumptions."

# Claude frontend/UX pass from a Codex-led task.
claude -p --model claude-opus-4-8 --effort high \
  "Review this frontend change for UX, visual polish, responsive behavior, and accessibility."
```

If your `~/.codex/config.toml` already sets `model = "gpt-5.5"` and
`model_reasoning_effort = "high"`, the bare `codex exec "..."` already uses them —
only add `-c model_reasoning_effort="xhigh"` when a task needs the deeper pass.

Patterns worth reaching for:

- **Second opinion on a hard bug or design.** Ask Codex to diagnose or propose
  independently (xhigh), then reconcile the two views. Disagreement is signal.
- **Independent implementation to compare.** Have both engines implement a tricky
  piece; take the stronger one and graft the best ideas from the other. Reduces
  single-model blind spots.
- **Parallel, independent workstreams.** Claude on module A, Codex on module B,
  when the two don't depend on each other.
- **Adversarial review.** One engine writes; the other reviews with fresh context
  and is told to try to *break* the change. `codex review` is a ready-made pass.

From **inside Claude Code**, prefer the Codex plugin if it's installed
(a `/codex` rescue skill or a `codex`-rescue subagent that shares the runtime);
otherwise the `codex exec` shell call above is the portable path. From **inside
Codex**, the symmetric move is to shell out to `claude -p "<prompt>"` for a
headless Claude pass when a second engine would help. The side that starts the
task does not own the whole task; it is responsible for pulling in the other
engine when the work warrants it.

## A concrete workflow shape

For a substantial task, a Fable-orchestrated flow that stays token-aware:

1. **Plan (Fable 5).** Decompose the task, decide what to fan out, and decide
   which steps need premium reasoning vs. bulk. Once GPT-5.6 Sol is available
   and verified, it can take this orchestrator role. Keep this context lean.
2. **Implement (Opus 4.8 / strongest verified GPT worker).** Most of the code,
   tests, and refactors go to Opus 4.8 or the strongest verified GPT-5.6
   Terra/Sol worker depending on the task. Use Claude for frontend design and
   UX-heavy implementation unless the user explicitly asks otherwise.
3. **Bulk work (Sonnet 5 only).** Use Sonnet 5 at low effort for mechanical,
   low-risk, high-volume work such as renames, extraction, or formatting.
4. **Cross-check (opposite engine).** If Claude/Opus implemented, review with
   Codex (`gpt-5.5` today, newer verified GPT when available). If GPT/Codex
   implemented, review with Opus 4.8. Reconcile disagreements explicitly.
5. **Verify + judge (Opus 4.8 / Fable 5, high effort).** Exercise the change,
   confirm it does what it should, and make the final go/no-go call. Reserve the
   premium tier for this last, decisive step.

Scale it to the task: a quick fix skips most of this and runs on one tier; a
large migration or audit uses the whole shape with a wider fan-out.

## Guardrails

- **Always the newest version.** Before pinning any model string, confirm it's the
  latest available for that engine; if a newer one shipped, use it. Update
  `~/.codex/config.toml` (`model`, `model_reasoning_effort`) accordingly.
- **Availability is conditional.** Everything above assumes the engine/tier is
  actually installed and authenticated. If it isn't, skip that step and say so.
- **Don't spend premium tiers on cheap work.** If a step doesn't change the
  outcome, Sonnet at low effort handles the bulk. Do not promote Sonnet to
  default worker for real implementation.
- **Cross-check, don't rubber-stamp.** A second engine only helps if it reasons
  independently. Use the opposite provider from the implementer and tell it to
  challenge the work, not to agree.
- **Verify before claiming done** (see `AGENTS.md`) — exercise the affected flow
  and report the real result, whichever engine or tier produced the change.
- **LUKSO facts still follow the source priority** in `AGENTS.md` /
  `LUKSO_CONTEXT.md`, no matter which engine wrote the text. Verify anything
  time-sensitive against live sources before publishing.
