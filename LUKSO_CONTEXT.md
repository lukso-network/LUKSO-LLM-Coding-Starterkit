# LUKSO_CONTEXT.md

Extended LUKSO knowledge for AI coding assistants (Claude Code, Codex, and
similar), portable across any LUKSO repo.

This is not a replacement for live sources. It is the baseline context to use
before writing or reviewing LUKSO code, copy, metadata, or ecosystem data. If a
fact can go stale, verify it before publishing. The concise version of this
lives in `AGENTS.md`; this file is the deeper reference.

## Source Priority

Use this order when facts conflict:

1. `https://lukso.network`
2. `https://docs.lukso.tech`
3. `https://github.com/lukso-network`, especially `docs`, `LIPs`,
   `lsp-smart-contracts`, and `network-configs`
4. Official LUKSO Medium, Common Ground, Discord, X, YouTube, and support pages
5. Direct project websites for ecosystem project facts
6. Third-party articles only as background, never as primary proof

Do not cite this file as the source in public-facing output. Use it to know what
to check.

## One-Line Positioning

LUKSO is an open, decentralized Layer 1 EVM blockchain for social, culture, and
creators, built around Universal Profiles and LUKSO Standard Proposals.

Good wording:

- "Layer 1 EVM blockchain"
- "built on an unmodified Ethereum protocol stack"
- "for social, culture, and creators"
- "Universal Profiles"
- "LUKSO Standard Proposals" or "LSPs"
- "digital assets"
- "on-chain identity"
- "The Grid"

Avoid:

- "L1 EVM Blockchain" in sentence copy
- "standardised smart profiles"
- "wallet replacement" as the only explanation
- "NFT 2.0" without explaining LSP8
- "ending spam", "spam-proof", "permanent", or "guaranteed"
- stale counts, closed program CTAs, or old migration language

## Network Facts

### Mainnet

- Network name: `LUKSO`
- Chain ID / network ID: `42`
- Currency symbol: `LYX`
- Genesis fork version: `0x42000001`
- Recommended wallet RPC in docs: `https://42.rpc.thirdweb.com`
- Official/public RPC also exists: `https://rpc.mainnet.lukso.network`
- Explorer: `https://explorer.lukso.network`
- Execution explorer: `https://explorer.execution.mainnet.lukso.network`
- Consensus explorer: `https://explorer.consensus.mainnet.lukso.network`
- Launchpad: `https://deposit.mainnet.lukso.network`
- Checkpoints: `https://checkpoints.mainnet.lukso.network`
- Network config source:
  `https://github.com/lukso-network/network-configs/tree/main/mainnet/shared`

### Testnet

- Network name: `LUKSO Testnet`
- Chain ID / network ID: `4201`
- Currency symbol: `LYXt`
- Fork version: `0x42010001`
- RPC URL: `https://rpc.testnet.lukso.network`
- WebSocket RPC: `wss://ws-rpc.testnet.lukso.network`
- Explorer: `https://explorer.execution.testnet.lukso.network`
- Faucet: `https://faucet.testnet.lukso.network`
- Launchpad: `https://deposit.testnet.lukso.network`
- Checkpoints: `https://checkpoints.testnet.lukso.network`
- Network config source:
  `https://github.com/lukso-network/network-configs/tree/main/testnet/shared`

### Architecture

LUKSO runs an unmodified Ethereum protocol stack with a consensus client and an
execution client. Ethereum tooling generally works on LUKSO because it is EVM
compatible. The differentiator is the application and standards layer:
Universal Profiles, LSP digital assets, permissions, metadata, relay execution,
and social primitives.

## Core Concepts

### Universal Profiles

Universal Profiles are smart contract based accounts built on ERC725 and LSP0.
They can hold assets, execute transactions, verify signatures, store profile
metadata, use permissioned controllers, and interact with apps as a richer
identity layer than a plain EOA.

Use this framing:

- "smart contract based profiles/accounts"
- "profiles that can hold assets and metadata"
- "identity and account layer for people, organizations, creators, and apps"
- "owned and controlled by the user through permissions"

Do not overclaim:

- Do not say all profile information is permanently stored on-chain.
- Prefer "profile metadata is tied to the profile and readable across apps".
- Be careful with "decentralized identity" if the sentence implies every data
  dependency is decentralized.

### Universal Profile Browser Extension

The Universal Profile Browser Extension is the main user-facing wallet/provider
for interacting with Universal Profiles and LUKSO dApps. Dapps connect to it
through normal web3 provider patterns, with LUKSO-specific support through
`@lukso/up-provider`.

### The Grid

The Grid is the customizable mini-app/profile space in the Universal Profile
experience. Use it when describing mini-apps, profile widgets, social surfaces,
and identity-aware apps. Do not describe The Grid as a generic feed only.

### LUKSO Standard Proposals

LSPs are LUKSO Standard Proposals. They are open standards for accounts,
metadata, digital assets, permissions, notifications, deployment, relay
execution, and social features.

Copy should normally say "LUKSO Standard Proposals" on first mention and "LSPs"
later.

## LSP Cheat Sheet

This is the working summary, not the full spec. Read the LIPs for authoritative
definitions.

- `LSP0` ERC725 Account:
  Foundation of Universal Profiles. Combines execution, data storage,
  signatures, receiver hooks, ownership, extensions, and call verification.
- `LSP1` Universal Receiver:
  Lets contracts and profiles react to incoming assets, value, follows, and
  other notifications.
- `LSP2` ERC725Y JSON Schema:
  Defines structured key-value metadata encoding for ERC725Y storage.
- `LSP3` Profile Metadata:
  Metadata schema for Universal Profiles, including name, description, images,
  links, and other profile information.
- `LSP4` Digital Asset Metadata:
  Metadata schema for LSP7 and LSP8 digital assets.
- `LSP5` Received Assets:
  Registry of assets a profile or vault has received.
- `LSP6` Key Manager:
  Permission layer for Universal Profiles. Controllers can get specific
  permissions instead of full account control.
- `LSP7` Digital Asset:
  Fungible digital asset standard, roughly comparable to ERC-20 but designed
  for LUKSO's metadata and receiver model.
- `LSP8` Identifiable Digital Asset:
  Unique asset standard, roughly comparable to ERC-721 but with richer
  token IDs, metadata, and receiver behavior.
- `LSP9` Vault:
  A smart contract container that can hold assets and execute operations.
- `LSP10` Received Vaults:
  Registry for vaults received or associated with an account.
- `LSP11` Basic Social Recovery:
  Recovery pattern for accounts. Mention only when discussing account recovery.
- `LSP12` Issued Assets:
  Registry of assets created or issued by a profile.
- `LSP14` Ownable2Step:
  Safer two-step ownership transfer.
- `LSP16` Universal Factory:
  Deployment factory standard.
- `LSP17` Contract Extension:
  Lets contracts route unknown function selectors to extension contracts.
- `LSP20` Call Verification:
  Verification layer used by Universal Profiles and Key Managers to authorize
  calls.
- `LSP23` Linked Contracts Factory:
  Deployment path for linked contracts, including Universal Profile plus Key
  Manager setups.
- `LSP25` Execute Relay Call:
  Meta-transaction standard for gasless or sponsored transactions.
- `LSP26` Follower System:
  On-chain follow/unfollow system for Universal Profiles.
- `LSP28` The Grid:
  Standard around profile grid data and mini-app presentation. Verify exact
  spec status before writing developer docs.

For general-audience copy, avoid listing every LSP. Mention Universal Profiles,
LSP7/LSP8, LSP25, LSP26, and The Grid only when relevant.

## Developer And Contract Context

Useful packages:

- `@lukso/lsp-smart-contracts`: Solidity contracts, ABIs, constants, interface
  IDs, data keys, permission constants, and type IDs.
- `@erc725/erc725.js`: encode, decode, fetch, and validate ERC725Y metadata.
- `@lukso/lsp-utils`: helper utilities for LSP development.
- `@lukso/up-provider`: provider integration for Universal Profile mini-apps.
- `@lukso/eip191-signer.js`: EIP-191 signing helpers for relay calls.

Useful repos:

- `https://github.com/lukso-network/LIPs`
- `https://github.com/lukso-network/lsp-smart-contracts`
- `https://github.com/lukso-network/docs`
- `https://github.com/lukso-network/network-configs`
- `https://github.com/lukso-network/lukso-playground`
- `https://github.com/lukso-network/tools-dapp-boilerplate`

Core mainnet addresses that are useful for developer context:

- LSP23 Linked Contracts Factory V2 (new profiles):
  `0x2302222D55e2087a5e092E57e1D35Ed24C4123E3`
  Deployed on LUKSO and most chains with the UP contracts (see
  deployments/DEPLOYED_CHAINS.md in lsp-smart-contracts). On a chain without it,
  deploy it first (see the LSP23 package README in lsp-smart-contracts).
- LSP23 Linked Contracts Factory V1 (existing V1 profiles only):
  `0x2300000A84D25dF63081feAa37ba6b62C4c89a30`
- UP Post Deployment Module:
  `0x000000000066093407b6704B89793beFfD0D8F00`
- LSP26 Follower System:
  `0xf01103E5a9909Fc0DBe8166dA7085e0285daDDcA`

LSP23 factory rules (a profile's address depends on its factory):

- Deploy new profiles with V2. V1 leaves the profile's initialization calldata
  out of the address salt, so others can occupy V1-predicted addresses by
  front-running or by deploying first on another chain.
- An existing profile keeps the factory it was created with, forever.
  Re-create it on another chain only with its stored factory address and exact
  deployment calldata (V1 for existing V1 profiles). Never swap, default,
  migrate or overwrite a stored factory; a record without one is V1, derived
  when reading.
- Adoption check: if code already exists at a V1-predicted address, treat it as
  the profile only if the factory's `DeployedERC1167Proxies` event has
  `primaryContractDeploymentInit.initializationCalldata` byte-equal to
  `initialize(0x000000000066093407b6704B89793beFfD0D8F00)` and
  `pendingOwner()` returns zero. Checks of `owner()`, `pendingOwner()` or
  `AddressPermissions[]` alone miss some attacks.

Do not publish implementation contract addresses in public-facing output unless
it is explicitly developer documentation and the addresses were rechecked
against docs or package constants.

## Relay And Gasless UX

LUKSO supports gasless user experiences through relay execution based on LSP25.
Good copy:

- "gasless transactions"
- "sponsored transactions"
- "apps can subsidize gas for smoother onboarding"
- "users can interact without holding LYX when the app sponsors gas"

Bad copy:

- "all transactions are free"
- "users never need gas"
- "gasless by default everywhere"

Verify current relayer product status before adding quota, beta, pricing, or
availability claims.

## Digital Assets

LUKSO's digital asset standards are LSP7 and LSP8.

Use:

- `LSP7 Digital Asset` for fungible tokens.
- `LSP8 Identifiable Digital Asset` for unique assets, NFTs, collections, and
  token IDs with richer metadata.
- "digital assets" for general audience contexts.

Avoid using only "NFT" if the point is broader than collectibles. LSP8 can be
explained as an NFT-like standard, but it is not just a copy of ERC-721.

## Social And Identity

LUKSO social primitives include:

- Universal Profiles as social/account identity.
- LSP26 for follow/unfollow relationships.
- The Grid for mini-app and profile presentation.
- Universal Receiver notifications for incoming assets and interactions.

Do not claim the whole social graph is complete or universal across every app
unless a specific integration proves it.

## Time-Sensitive Context

These change over time. Verify against live sources before writing anything that
depends on them:

- LYXe to LYX migration: the official migration dApp says migration has ended.
  Do not use "Migrate now", "Connect wallet", or active migration language
  without rechecking `https://migrate.lukso.network`.
- Grants and programs (for example grant waves, Luminaries, Hack The Grid):
  treat as archived/closed unless official sources show an active wave. Do not
  invent applicant counts, winner lists, or funding terms.
- Counts and metrics: validator counts, user counts, project counts, and TVL
  require live data. Do not hard-code them.

## Ecosystem Project Context

Use direct project sources before writing project descriptions.

Publicly important projects and surfaces:

- Universal Everything:
  Profile browser and social surface for Universal Profiles, including The Grid.
- Universal Page:
  Marketplace and tooling around LUKSO digital assets and Universal Profiles.
- The Dematerialised:
  Digital fashion and phygital marketplace associated with LUKSO's fashion and
  creative economy story.
- Common Ground:
  Community platform used by LUKSO community spaces.
- Universal Swaps:
  DEX for swaps between LYX and LSP7 assets.
- Stakingverse:
  Liquid staking and staking education for LUKSO.
- Envio:
  GraphQL indexer for Universal Profiles, LSP7, LSP8, and LUKSO data.
- Dappnode:
  Node and validator infrastructure route for easier self-hosting.
- DIA:
  Oracle/data feeds available for LUKSO.

### Ecosystem Data Hygiene

When maintaining any dataset of LUKSO projects:

- `website`, `twitter`, `github`, and `universalProfile` must be full `https://`
  URLs.
- `twitter` must be an X/Twitter URL, not a handle or Universal Profile.
- `github` must be a GitHub URL or omitted.
- `smartContract` must be a valid `0x...` address or explorer URL, or omitted.
- Remove placeholders such as `N/A`, `NA`, `None`, `/`, "not deployed", and
  internal notes. Omit unknown values instead of publishing filler.
- Keep names in official casing: `KuCoin`, `DeFiLlama`, `Privy`, `Softstack`,
  `Vogue Italia`, `Universal Profiles`, `Web3`.

## Founder And Organization Context

Fabian Vogelsteller:

- LUKSO co-founder and chief architect.
- Known for ERC-20, web3.js, Ethereum Wallet, Mist-era Ethereum work, and ERC725.
- Use "Co-founder Fabian Vogelsteller", not "CoFounder".

Marjorie Hernandez:

- LUKSO co-founder.
- Associated with digital fashion, creative economy strategy, and The
  Dematerialised.

FNCΞ:

- Foundation for the New Creative Economies.
- Supports the LUKSO ecosystem through funding, research, education, events, and
  partnerships.

Be careful with legal/entity descriptions. If the context is legal, foundation,
or governance related, verify exact names and roles.

## Example Phrasings

### Universal Profiles

> Universal Profiles are smart contract based profiles for people,
> organizations, creators, and apps. They can hold assets, store metadata, use
> permissions, and interact across LUKSO applications.

Short:

> Universal Profiles give users a portable on-chain identity and smart account
> for apps, assets, and social experiences.

### LSP Standards

> LUKSO Standard Proposals define interoperable accounts, digital assets,
> metadata, permissions, notifications, relay execution, and social primitives.

Short:

> LSPs are the open standards behind Universal Profiles, digital assets, and
> social interactions on LUKSO.

### LSP7/LSP8

> LSP7 and LSP8 give creators and apps richer digital asset standards with
> metadata, receiver notifications, and interoperability across LUKSO apps.

### Gasless

> Apps can sponsor interactions through LSP25 relay execution, helping users get
> started without needing LYX for every first action.

### Migration

Good if still ended:

> The LYXe to LYX migration has ended. The official migration dApp no longer
> accepts LYXe.

Bad:

> Migrate your LYXe today.

## Claims To Avoid Or Verify Hard

Avoid:

- "permanently recorded on-chain" for profile metadata.
- "fully decentralized" for features using centralized forms, CDNs, relayers, or
  project-hosted APIs.
- "ending spam" for Universal Receiver or LSP1.
- "the only", "first", "largest", or "official" unless sourced.
- Validator counts, user counts, project counts, or TVL without live data.
- Active grants/applications/migration language without live verification.

Prefer:

- "can"
- "enables"
- "helps"
- "supports"
- "designed for"
- "interoperable"
- "portable"

## Useful Source URLs

- Website: `https://lukso.network`
- Docs: `https://docs.lukso.tech`
- Overview: `https://docs.lukso.tech/learn/overview/`
- Developer quickstart: `https://docs.lukso.tech/learn/getting-started/`
- Benefits of standards:
  `https://docs.lukso.tech/learn/benefits-lukso-standards/`
- Universal Profile connect guide:
  `https://docs.lukso.tech/learn/universal-profile/connect-profile/connect-up/`
- Digital assets guide:
  `https://docs.lukso.tech/learn/digital-assets/getting-started/`
- Mainnet params:
  `https://docs.lukso.tech/networks/mainnet/parameters/`
- Testnet params:
  `https://docs.lukso.tech/networks/testnet/parameters/`
- LIPs: `https://github.com/lukso-network/LIPs`
- LSP contracts: `https://github.com/lukso-network/lsp-smart-contracts`
- Network configs: `https://github.com/lukso-network/network-configs`
- Migration dApp: `https://migrate.lukso.network`
- Universal Everything: `https://universaleverything.io`
- Common Ground LUKSO: `https://app.cg/c/LUKSO/`

## Final Instruction

Use this file to reason about LUKSO with confidence. Use live sources to prove
you are still right.
