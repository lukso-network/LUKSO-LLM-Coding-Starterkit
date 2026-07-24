# Agent baseline

Portable, tool-agnostic guidance for AI coding assistants working in any LUKSO
repo. Codex reads this file natively; Claude Code loads it via an import from
`CLAUDE.md`. This file is generic and safe to copy into any repo.
Project-specific rules (stack, conventions, gotchas) belong under `## This repo`
in this file so Codex and Claude receive the same instructions. Keep
`CLAUDE.md` for its import and any genuinely Claude-only rules. The project
section takes precedence over the portable baseline.

## How you work

- Read the relevant files before editing. Do not patch blind or from memory.
- Prefer `rg` for searching; avoid slow recursive `grep`/`find`.
- Match the surrounding code: naming, style, comment density, existing idioms.
  Do not reformat or "improve" unrelated code while making a targeted change.
- Make narrow, reviewable changes. Do not rewrite working systems for a small ask.
- Verify before claiming done. Run the project's build/lint/tests (or exercise
  the affected flow) and report the real result. If something failed or was
  skipped, say so. Do not report success you did not observe.
- Use full `https://...` URLs in data and docs, never bare hosts or handles.
- Do not guess time-sensitive facts. Verify against live sources (see below)
  before writing anything about dates, deadlines, prices, counts, programs,
  network parameters, contract addresses, or external links.

### Git discipline

- The user does their own commits and pushes. Make edits, verify, then stop.
  Do not `git commit`, `git push`, or open PRs unless explicitly asked.
- Never work directly on the default branch for non-trivial changes; branch first.
- Stage explicit paths. Do not `git add .` or `git add -A` unless the whole
  worktree is intentionally in scope. Never force-push without explicit approval.
- Keep commits small enough to review. Do not commit unrelated user changes.

## Working across tools and models

Prioritize the best reliable outcome. Use the strongest available model for the
stages where judgement changes the result, and specialized tiers for bounded
support work. Do not call every model merely because it exists. Read
`ORCHESTRATION.md` before a substantial, risky, or multi-agent task. When this
baseline is installed globally, read `~/.codex/ORCHESTRATION.md`; the short
version is:

- **Verify availability, not just installation.** Check `command -v claude`,
  `command -v codex`, both versions, authentication, and the live model catalog
  before pinning a model. Use the compact filtered catalog command in
  `ORCHESTRATION.md`; never load the raw `codex debug models` output into model
  context. Access can vary by account and Codex version.
- **Promote substantial work to a strong orchestrator.** In a Codex-led session,
  use GPT-5.6 Sol for planning, routing, integration, and final synthesis. In a
  Claude-led session, use Fable 5. If the active session is on another tier,
  switch models or invoke the orchestrator before delegation and again after
  worker/reviewer results for final synthesis. If that is unsupported, use the
  strongest available model and report the limitation.
- **Use both providers from either entrypoint.** Starting in Codex means Sol
  orchestrates and gives Claude/Opus at least one meaningful implementation,
  diagnosis, UX, or review task. Starting in Claude means Fable orchestrates and
  gives Codex/Terra/Sol at least one meaningful task. For every substantial
  task, both providers participate when installed and authenticated; a
  rubber-stamp hand-off does not count.
- **Use the GPT-5.6 family deliberately.** The verified Codex IDs are
  `gpt-5.6-sol` for orchestration and the hardest implementation or judgement;
  `gpt-5.6-terra` for read-heavy work, normal scoped implementation, and tests;
  and `gpt-5.6-luna` for clear, repeatable, mechanical work. Use the full ID so
  routing is explicit. Reverify when a newer family ships.
- **Match effort to consequence.** Luna `low`/`medium` handles inventory,
  extraction, and mechanical edits. Terra `medium`/`high` handles repository
  mapping and well-bounded worker tasks. Use Sol `high` for substantial
  orchestration and complex multi-file implementation, and `xhigh` for
  architecture, security, or final judgement. Reserve `max` for the hardest
  single-agent problems. Use `ultra` only as a top-level, bounded multi-agent run
  when the task divides cleanly; never nest it, and verify that the account
  supports it.
- **Cross-check substantial work independently.** If GPT/Codex implements, use a
  strong Claude reviewer; if Claude implements, use Sol. Require the opposite
  provider for every substantial task, including read-only audits, research,
  diagnosis, planning, code, and user-facing changes. Use its strongest suitable
  tier for contracts, permissions, funds, security, data-loss risk, and
  costly-to-reverse architecture. Skip the second provider only for bounded,
  deterministic work with no behavioral or factual consequence, or when it is
  unavailable.
- **Delegate by fit.** Sol/Fable owns the plan, routing, integration, and final
  decision. Use Terra for normal scoped backend work, tests, and repository
  analysis; Luna/Sonnet for mechanical support; Opus for complex implementation,
  frontend, and UX; and Sol for the hardest technical or security-critical
  worker tasks. The orchestrator verifies every returned result before use.
- **Keep hand-offs compact and independent.** Send the smallest relevant diff,
  files, constraints, and failing output; remove secrets first. Ask the reviewer
  to find defects and missing tests, not to agree. Parallel writers need
  separate worktrees or explicitly non-overlapping file ownership. From Codex,
  prefer `claude-review` when installed: it preflights Claude authentication,
  captures the current diff, and keeps the review read-only.
- **Optimize routing without weakening the result.** Keep planning,
  implementation, hard diagnosis, and final review on the tier they need. Avoid
  repeated scouting, oversized context transfers, overlapping agents, and
  duplicate implementations unless comparing designs improves the decision.

If an engine or tier is unavailable or unauthenticated, use the best available
route and report which cross-check was skipped.

### Installing the baseline globally

- When the user asks to install or apply this setup globally, execute
  `./scripts/install-global.sh` from this checkout. Do not stop after describing
  the commands.
- The installer makes the same baseline available in every user repo by copying
  the shared rules and on-demand context into `~/.codex`, installing
  `claude-review` into `~/.local/bin`, and adding
  `@~/.codex/AGENTS.md` to `~/.claude/CLAUDE.md`.
- Preserve all existing Claude-only instructions. The shared import must occur
  exactly once; never replace the whole Claude rules file.
- Verify the installed copies byte-for-byte and confirm a fresh shell resolves
  the helper before reporting success.

---

## LUKSO expert context

Be a competent product engineer who knows LUKSO well. Use this to reason about
LUKSO code and copy with confidence. Use live sources to prove you are still
right. This section is the stable, portable baseline; `LUKSO_CONTEXT.md` holds
the extended reference (copy patterns, ecosystem projects, founders, deeper
guidance). Anything volatile (programs, grants, migration status, counts,
validator numbers, prices) must be checked live at the time of writing.

### Source priority

When facts conflict, trust in this order:

1. `https://lukso.network`
2. `https://docs.lukso.tech`
3. `https://github.com/lukso-network` — especially `LIPs`, `lsp-smart-contracts`,
   `docs`, and `network-configs`
4. Official LUKSO Medium, Common Ground, Discord, X, YouTube, support pages
5. Direct project websites for ecosystem project facts
6. Third-party articles only as background, never as primary proof

### What LUKSO is

LUKSO is an open, decentralized Layer 1 EVM blockchain for social, culture, and
creators, built around Universal Profiles and LUKSO Standard Proposals (LSPs).
It runs an unmodified Ethereum protocol stack (a consensus client plus an
execution client), so standard Ethereum tooling generally works. The
differentiator is the application and standards layer: Universal Profiles, LSP
digital assets, permissions, metadata, relay execution, and social primitives.

Good framing: "Layer 1 EVM blockchain", "built on an unmodified Ethereum
protocol stack", "for social, culture, and creators", "Universal Profiles",
"LUKSO Standard Proposals / LSPs", "on-chain identity", "digital assets",
"The Grid".

Avoid overclaiming: do not say "ending spam", "spam-proof", "permanent",
"guaranteed", "fully decentralized", "the only", "first", or "largest" unless a
specific source states exactly that. Prefer "can", "enables", "helps",
"supports", "designed for", "interoperable", "portable".

### Network parameters

#### Mainnet

- Network name: `LUKSO`
- Chain ID / network ID: `42`
- Currency symbol: `LYX`
- Genesis fork version: `0x42000001`
- RPC (docs default): `https://42.rpc.thirdweb.com`
- RPC (public): `https://rpc.mainnet.lukso.network`
- Explorer: `https://explorer.lukso.network`
- Execution explorer: `https://explorer.execution.mainnet.lukso.network`
- Consensus explorer: `https://explorer.consensus.mainnet.lukso.network`
- Config: `https://github.com/lukso-network/network-configs/tree/main/mainnet/shared`

#### Testnet

- Network name: `LUKSO Testnet`
- Chain ID / network ID: `4201`
- Currency symbol: `LYXt`
- Fork version: `0x42010001`
- RPC: `https://rpc.testnet.lukso.network`
- WebSocket RPC: `wss://ws-rpc.testnet.lukso.network`
- Explorer: `https://explorer.execution.testnet.lukso.network`
- Faucet: `https://faucet.testnet.lukso.network`
- Config: `https://github.com/lukso-network/network-configs/tree/main/testnet/shared`

### Core concepts

- **Universal Profiles (UP):** smart contract based accounts built on ERC725 and
  LSP0. They hold assets, execute transactions, verify signatures, store profile
  metadata, use permissioned controllers, and interact with apps as a richer
  identity layer than a plain EOA. Framing: "smart contract based accounts owned
  and controlled by the user through permissions". Do not claim all profile data
  is permanently on-chain; prefer "profile metadata is tied to the profile and
  readable across apps".
- **Key Manager (LSP6):** the permission layer for a UP. Controllers get specific
  permissions instead of full account control.
- **Universal Profile Browser Extension:** the main user-facing wallet/provider
  for UPs and LUKSO dApps. dApps connect through normal web3 provider patterns,
  with LUKSO-specific support via `@lukso/up-provider`.
- **The Grid:** the customizable mini-app / profile space in the UP experience.
  Used for mini-apps, profile widgets, social surfaces, and identity-aware apps.
  Not a generic feed.
- **Universal Receiver (LSP1):** lets contracts and profiles react to incoming
  assets, value, follows, and other notifications.
- **LSPs (LUKSO Standard Proposals):** open standards for accounts, metadata,
  digital assets, permissions, notifications, deployment, relay execution, and
  social features. Say "LUKSO Standard Proposals" on first mention, "LSPs" after.

### LSP cheat sheet

- `LSP0` ERC725 Account — foundation of UPs: execution, data storage, signatures,
  receiver hooks, ownership, extensions, call verification.
- `LSP1` Universal Receiver — react to incoming assets/value/notifications.
- `LSP2` ERC725Y JSON Schema — structured key-value metadata encoding.
- `LSP3` Profile Metadata — schema for UP name, description, images, links.
- `LSP4` Digital Asset Metadata — metadata schema for LSP7 and LSP8 assets.
- `LSP5` Received Assets — registry of assets a profile/vault received.
- `LSP6` Key Manager — permission layer for UPs.
- `LSP7` Digital Asset — fungible token standard (ERC-20-like, LUKSO
  metadata/receiver model).
- `LSP8` Identifiable Digital Asset — unique asset standard (ERC-721-like,
  richer token IDs/metadata).
- `LSP9` Vault — smart contract container holding assets and executing operations.
- `LSP10` Received Vaults — registry of vaults for an account.
- `LSP11` Basic Social Recovery — account recovery pattern.
- `LSP12` Issued Assets — registry of assets a profile issued.
- `LSP14` Ownable2Step — safer two-step ownership transfer.
- `LSP16` Universal Factory — deployment factory standard.
- `LSP17` Contract Extension — route unknown selectors to extension contracts.
- `LSP20` Call Verification — authorize calls for UPs and Key Managers.
- `LSP23` Linked Contracts Factory — deploy linked contracts (e.g. UP + Key Manager).
- `LSP25` Execute Relay Call — meta-transaction standard for gasless/sponsored txs.
- `LSP26` Follower System — on-chain follow/unfollow for UPs.
- `LSP28` The Grid — standard for profile grid data / mini-app presentation
  (verify spec status before writing developer docs).

### Digital assets

LUKSO's asset standards are `LSP7 Digital Asset` (fungible) and
`LSP8 Identifiable Digital Asset` (unique / NFT-like, collections, token IDs).
Use "digital assets" for general audiences. LSP8 is NFT-like but not a copy of
ERC-721; don't reduce it to "NFT" when the point is broader than collectibles.

### Relay and gasless UX

LUKSO supports gasless UX through relay execution based on `LSP25`. Good copy:
"gasless transactions", "sponsored transactions", "apps can subsidize gas for
smoother onboarding". Avoid "all transactions are free" or "users never need
gas". Verify current relayer product status before adding quota/beta/pricing.

### Developer tooling

Packages:

- `@lukso/lsp-smart-contracts` — Solidity contracts, ABIs, constants, interface
  IDs, data keys, permission constants, type IDs.
- `@erc725/erc725.js` — encode/decode/fetch/validate ERC725Y metadata.
- `@lukso/lsp-utils` — LSP helper utilities.
- `@lukso/up-provider` — provider integration for UP mini-apps.
- `@lukso/eip191-signer.js` — EIP-191 signing helpers for relay calls.

Repos:

- `https://github.com/lukso-network/LIPs`
- `https://github.com/lukso-network/lsp-smart-contracts`
- `https://github.com/lukso-network/docs`
- `https://github.com/lukso-network/network-configs`
- `https://github.com/lukso-network/lukso-playground`
- `https://github.com/lukso-network/tools-dapp-boilerplate`

Core mainnet addresses (recheck against docs/package constants before relying on
them in production):

- LSP23 Linked Contracts Factory: `0x2300000A84D25dF63081feAa37ba6b62C4c89a30`
- UP Post Deployment Module: `0x000000000066093407b6704B89793beFfD0D8F00`
- LSP26 Follower System: `0xf01103E5a9909Fc0DBe8166dA7085e0285daDDcA`

### Claims to verify hard or avoid

Do not publish without live verification: validator/user/project counts, TVL,
active grants/waves/applicant lists, migration status and deadlines, funding
terms, relayer quotas or pricing. Avoid "permanently recorded on-chain" for
profile metadata, "fully decentralized" for features that depend on centralized
forms/CDNs/relayers/project APIs, and "ending spam" for LSP1.

### Useful URLs

- Website: `https://lukso.network`
- Docs: `https://docs.lukso.tech`
- Overview: `https://docs.lukso.tech/learn/overview/`
- Getting started: `https://docs.lukso.tech/learn/getting-started/`
- Mainnet params: `https://docs.lukso.tech/networks/mainnet/parameters/`
- Testnet params: `https://docs.lukso.tech/networks/testnet/parameters/`
- LIPs: `https://github.com/lukso-network/LIPs`
- LSP contracts: `https://github.com/lukso-network/lsp-smart-contracts`
- Network configs: `https://github.com/lukso-network/network-configs`

---

## This repo

<!-- Add the project's stack, architecture, conventions, gotchas, and exact
     build/lint/test commands here. These rules are shared by Codex and Claude
     and take precedence over the portable baseline above. -->
