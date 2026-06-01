#!/usr/bin/env bash
set -euo pipefail

target="${1:-both}"
skill_name="six-sigma-verification-stage"
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source_dir="$repo_root/skills/$skill_name"

install_skill() {
  local destination_root="$1"
  local destination="$destination_root/$skill_name"
  mkdir -p "$destination_root"
  rm -rf "$destination"
  cp -R "$source_dir" "$destination"
  echo "Installed $skill_name to $destination"
}

case "$target" in
  codex)
    install_skill "$HOME/.codex/skills"
    ;;
  claude)
    install_skill "$HOME/.claude/skills"
    ;;
  both)
    install_skill "$HOME/.codex/skills"
    install_skill "$HOME/.claude/skills"
    ;;
  *)
    echo "Usage: ./install.sh [codex|claude|both]" >&2
    exit 1
    ;;
esac
