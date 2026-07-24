#!/bin/sh

set -eu

script_dir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
repo_dir="$(dirname "$script_dir")"
codex_dir="$HOME/.codex"
claude_rules="$HOME/.claude/CLAUDE.md"
shared_import='@~/.codex/AGENTS.md'
general_repo_url='https://github.com/JordyDutch/multi-provider-orchestration.git'
general_cache="${XDG_DATA_HOME:-$HOME/.local/share}/multi-provider-orchestration"

verify_copy() {
  source_file="$1"
  target_file="$2"

  if ! cmp -s "$source_file" "$target_file"; then
    printf 'Verification failed: %s differs from %s\n' \
      "$target_file" "$source_file" >&2
    exit 4
  fi
}

if [ -n "${MULTI_PROVIDER_ORCHESTRATION_DIR:-}" ]; then
  general_dir="$MULTI_PROVIDER_ORCHESTRATION_DIR"
elif [ -x "$repo_dir/../multi-provider-orchestration/scripts/install-global.sh" ]; then
  general_dir="$repo_dir/../multi-provider-orchestration"
elif [ -x "$general_cache/scripts/install-global.sh" ]; then
  general_dir="$general_cache"
  if command -v git >/dev/null 2>&1 &&
    [ -d "$general_cache/.git" ] &&
    [ -z "$(git -C "$general_cache" status --short)" ]; then
    if git -C "$general_cache" fetch origin main >/dev/null 2>&1; then
      if ! git -C "$general_cache" merge --ff-only FETCH_HEAD >/dev/null 2>&1; then
        printf '%s\n' \
          "Warning: cached general orchestration checkout could not fast-forward." \
          "Using the existing checkout at $general_cache." >&2
      fi
    else
      printf '%s\n' \
        "Warning: could not refresh $general_cache from GitHub." \
        "Using the existing cached checkout." >&2
    fi
  elif command -v git >/dev/null 2>&1 &&
    [ -d "$general_cache/.git" ]; then
    printf '%s\n' \
      "Warning: cached general orchestration checkout has local changes." \
      "Using it without updating: $general_cache" >&2
  fi
else
  if ! command -v git >/dev/null 2>&1; then
    printf '%s\n' \
      "Cannot install the general orchestration baseline: git is unavailable." \
      "Clone $general_repo_url and set MULTI_PROVIDER_ORCHESTRATION_DIR." >&2
    exit 5
  fi

  if [ -e "$general_cache" ]; then
    printf '%s\n' \
      "Cannot install the general orchestration baseline: cache is incomplete." \
      "Move or remove $general_cache, then rerun the installer." >&2
    exit 7
  fi

  mkdir -p "$(dirname "$general_cache")"
  git clone --depth 1 "$general_repo_url" "$general_cache"
  general_dir="$general_cache"
fi

if [ ! -x "$general_dir/scripts/install-global.sh" ]; then
  printf 'General orchestration installer not found under %s\n' \
    "$general_dir" >&2
  exit 6
fi

"$general_dir/scripts/install-global.sh"

mkdir -p "$codex_dir"

if [ -f "$codex_dir/LUKSO_CONTEXT.md" ] &&
  ! cmp -s "$repo_dir/LUKSO_CONTEXT.md" "$codex_dir/LUKSO_CONTEXT.md"; then
  backup_file="$codex_dir/LUKSO_CONTEXT.md.backup.$(date +%Y%m%d%H%M%S).$$"
  cp -p "$codex_dir/LUKSO_CONTEXT.md" "$backup_file"
  printf 'Backed up %s to %s\n' \
    "$codex_dir/LUKSO_CONTEXT.md" "$backup_file"
fi

install -m 644 "$repo_dir/LUKSO_CONTEXT.md" "$codex_dir/LUKSO_CONTEXT.md"

verify_copy "$general_dir/AGENTS.md" "$codex_dir/AGENTS.md"
verify_copy "$general_dir/ORCHESTRATION.md" "$codex_dir/ORCHESTRATION.md"
verify_copy \
  "$general_dir/scripts/claude-review.sh" "$HOME/.local/bin/claude-review"
verify_copy \
  "$general_dir/scripts/claude-review.sh" "$HOME/.local/bin/fable-review"
verify_copy \
  "$general_dir/scripts/sol-review.sh" "$HOME/.local/bin/sol-review"
verify_copy "$repo_dir/LUKSO_CONTEXT.md" "$codex_dir/LUKSO_CONTEXT.md"
test "$(grep -c -xF "$shared_import" "$claude_rules")" -eq 1

printf '%s\n' \
  "Installed the general multi-provider baseline plus LUKSO context:" \
  "  $codex_dir/AGENTS.md" \
  "  $codex_dir/ORCHESTRATION.md" \
  "  $codex_dir/LUKSO_CONTEXT.md" \
  "  $HOME/.local/bin/claude-review" \
  "  $HOME/.local/bin/fable-review" \
  "  $HOME/.local/bin/sol-review" \
  "LUKSO project rules remain in this repo's AGENTS.md overlay."
