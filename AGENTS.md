# LUKSO project overlay

This file adds LUKSO-specific engineering context to the general
multi-provider orchestration baseline. The general baseline is the source of
truth for workflow, Git discipline, model routing, delegation, review, and
verification.

## Imported general orchestration baseline

- Install or refresh the general baseline with `./scripts/install-global.sh`.
- Codex loads the general rules from `~/.codex/AGENTS.md` and merges this
  repository overlay on top.
- Claude loads the same global rules through `~/.claude/CLAUDE.md`, then
  imports this repository overlay through the local `CLAUDE.md`.
- Read `~/.codex/ORCHESTRATION.md` before substantial, risky, multi-model, or
  multi-agent work. Do not maintain a second orchestration copy in this repo.
- The general workflow rules govern unless `## This repo` contains a more
  specific project rule. The LUKSO sections below supplement those rules with
  domain context.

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

- LSP23 Linked Contracts Factory V2: `0x2302222D55e2087a5e092E57e1D35Ed24C4123E3`
  (new profiles; deployed on LUKSO and most chains with the UP contracts)
- LSP23 Linked Contracts Factory V1: `0x2300000A84D25dF63081feAa37ba6b62C4c89a30`
  (existing V1 profiles only)
- UP Post Deployment Module: `0x000000000066093407b6704B89793beFfD0D8F00`
- LSP26 Follower System: `0xf01103E5a9909Fc0DBe8166dA7085e0285daDDcA`

LSP23 factory rules (a profile's address depends on its factory):

- Deploy new profiles with V2. V1 leaves the profile's init calldata out of the
  address salt, so others can occupy V1-predicted addresses.
- An existing profile keeps the factory it was created with. Re-create it on
  another chain only with its stored factory and exact deployment calldata
  (V1 for existing V1 profiles). Never swap, default or overwrite a stored
  factory; a record without one is V1.
- Code already at a V1-predicted address: adopt it only if the factory's
  `DeployedERC1167Proxies` event has
  `primaryContractDeploymentInit.initializationCalldata` byte-equal to
  `initialize(0x000000000066093407b6704B89793beFfD0D8F00)` and
  `pendingOwner()` is zero. `owner()` and permission checks alone miss attacks.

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
