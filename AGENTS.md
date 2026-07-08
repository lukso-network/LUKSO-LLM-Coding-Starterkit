# Agent baseline

Portable, tool-agnostic guidance for AI coding assistants working in any LUKSO
repo. Codex reads this file natively; Claude Code loads it via an import from
`CLAUDE.md`. This file is generic and safe to copy into any repo.
Project-specific rules (stack, conventions, gotchas) belong in `CLAUDE.md` under
"This repo" and take precedence over anything below.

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

Use every capable engine and model tier that is actually available, and put each
where it earns its cost. `ORCHESTRATION.md` is the full playbook; the short
version:

- **Always use the newest version of each model — never pin an old one.** Today
  that's Claude **Fable 5 / Opus 4.8 / Sonnet 5** and Codex **GPT-5.5**. When
  OpenAI ships **GPT-5.6 Sol / Terra** or newer, verify the exact model IDs live
  and adopt them automatically.
- **Use both engines when both are installed.** Check with `command -v claude`
  and `command -v codex`. Drive with whichever tool you're running inside, and
  bring in the other (Claude Code ⇄ OpenAI Codex CLI) whenever the task is
  non-trivial, risky, or benefits from independent judgement. The entrypoint
  must not decide the quality bar: Claude-started work should call Codex when
  needed, and Codex-started work should call Claude when needed. Both read
  `AGENTS.md`, so a hand-off keeps the same context. `codex exec "<prompt>"` is
  the portable headless call; `codex review` is a ready-made review pass. Run
  Codex on the latest GPT (`gpt-5.5`) at **high** reasoning, **xhigh** for the
  hardest cross-checks (`-c model_reasoning_effort="xhigh"`).
- **Route by difficulty, not habit.** Orchestrate with **Fable 5**
  (`claude-fable-5`) now, or **GPT-5.6 Sol** once it is available and verified.
  Use **Opus 4.8** or the strongest verified **GPT-5.6 Terra / Sol** worker for
  coding/default worker duties depending on the task. Use Claude for frontend
  design and UX work unless the user explicitly asks otherwise. Keep **Sonnet
  5** (`claude-sonnet-5`) only for low-effort bulk work.
- **Always cross-check with the opposite engine.** If Claude/Opus implements,
  Codex reviews; if GPT/Codex implements, Opus reviews. The second engine is an
  independent adversarial pass, not a rubber stamp.
- **Be token-efficient without lowering quality.** Scout cheap and delegate
  heavy; match each subtask to the cheapest tier that does it well; turn `effort`
  down on mechanical stages and up only on the hard verify/judge; hand off
  compact, structured results, not prose dumps. Spend the premium tiers only
  where they change the outcome.

If an engine or tier isn't installed/authenticated, skip that step and say so.

---

# LUKSO expert context

Be a competent product engineer who knows LUKSO well. Use this to reason about
LUKSO code and copy with confidence. Use live sources to prove you are still
right. This section is the stable, portable baseline; `LUKSO_CONTEXT.md` holds
the extended reference (copy patterns, ecosystem projects, founders, deeper
guidance). Anything volatile (programs, grants, migration status, counts,
validator numbers, prices) must be checked live at the time of writing.

## Source priority

When facts conflict, trust in this order:

1. `https://lukso.network`
2. `https://docs.lukso.tech`
3. `https://github.com/lukso-network` — especially `LIPs`, `lsp-smart-contracts`,
   `docs`, and `network-configs`
4. Official LUKSO Medium, Common Ground, Discord, X, YouTube, support pages
5. Direct project websites for ecosystem project facts
6. Third-party articles only as background, never as primary proof

## What LUKSO is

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

## Network parameters

### Mainnet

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

### Testnet

- Network name: `LUKSO Testnet`
- Chain ID / network ID: `4201`
- Currency symbol: `LYXt`
- Fork version: `0x42010001`
- RPC: `https://rpc.testnet.lukso.network`
- WebSocket RPC: `wss://ws-rpc.testnet.lukso.network`
- Explorer: `https://explorer.execution.testnet.lukso.network`
- Faucet: `https://faucet.testnet.lukso.network`
- Config: `https://github.com/lukso-network/network-configs/tree/main/testnet/shared`

## Core concepts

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

## LSP cheat sheet

- `LSP0` ERC725 Account — foundation of UPs: execution, data storage, signatures,
  receiver hooks, ownership, extensions, call verification.
- `LSP1` Universal Receiver — react to incoming assets/value/notifications.
- `LSP2` ERC725Y JSON Schema — structured key-value metadata encoding.
- `LSP3` Profile Metadata — schema for UP name, description, images, links.
- `LSP4` Digital Asset Metadata — metadata schema for LSP7 and LSP8 assets.
- `LSP5` Received Assets — registry of assets a profile/vault received.
- `LSP6` Key Manager — permission layer for UPs.
- `LSP7` Digital Asset — fungible token standard (ERC-20-like, LUKSO metadata/receiver model).
- `LSP8` Identifiable Digital Asset — unique asset standard (ERC-721-like, richer token IDs/metadata).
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

## Digital assets

LUKSO's asset standards are `LSP7 Digital Asset` (fungible) and
`LSP8 Identifiable Digital Asset` (unique / NFT-like, collections, token IDs).
Use "digital assets" for general audiences. LSP8 is NFT-like but not a copy of
ERC-721; don't reduce it to "NFT" when the point is broader than collectibles.

## Relay and gasless UX

LUKSO supports gasless UX through relay execution based on `LSP25`. Good copy:
"gasless transactions", "sponsored transactions", "apps can subsidize gas for
smoother onboarding". Avoid "all transactions are free" or "users never need
gas". Verify current relayer product status before adding quota/beta/pricing.

## Developer tooling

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

## Claims to verify hard or avoid

Do not publish without live verification: validator/user/project counts, TVL,
active grants/waves/applicant lists, migration status and deadlines, funding
terms, relayer quotas or pricing. Avoid "permanently recorded on-chain" for
profile metadata, "fully decentralized" for features that depend on centralized
forms/CDNs/relayers/project APIs, and "ending spam" for LSP1.

## Useful URLs

- Website: `https://lukso.network`
- Docs: `https://docs.lukso.tech`
- Overview: `https://docs.lukso.tech/learn/overview/`
- Getting started: `https://docs.lukso.tech/learn/getting-started/`
- Mainnet params: `https://docs.lukso.tech/networks/mainnet/parameters/`
- Testnet params: `https://docs.lukso.tech/networks/testnet/parameters/`
- LIPs: `https://github.com/lukso-network/LIPs`
- LSP contracts: `https://github.com/lukso-network/lsp-smart-contracts`
- Network configs: `https://github.com/lukso-network/network-configs`
