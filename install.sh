#!/usr/bin/env bash
# Install or update tmux plugins declared in tmux.conf.
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmux_conf="${TMUX_CONF:-${script_dir}/tmux.conf}"
plugin_dir="${TMUX_PLUGIN_DIR:-${HOME}/.local/share/tmux/plugins}"

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  cat <<'USAGE'
Usage: ./install.sh

Installs or updates tmux plugins declared in tmux.conf.

Environment variables:
  TMUX_CONF        Path to the tmux config to read.
  TMUX_PLUGIN_DIR Path where plugins should be installed.
USAGE
  exit 0
fi

command -v git >/dev/null 2>&1 || {
  echo "Error: git is required." >&2
  exit 1
}

[[ -f "$tmux_conf" ]] || {
  echo "Error: tmux config not found at ${tmux_conf}" >&2
  exit 1
}

mkdir -p "$plugin_dir"

awk '
  $0 ~ /^[[:space:]]*set(-option)?[[:space:]]+-g[[:space:]]+@plugin[[:space:]]+/ {
    line = $0
    sub(/^[^\047"]*[\047"]/, "", line)
    sub(/[\047"].*$/, "", line)
    if (line != "") print line
  }
' "$tmux_conf" | while IFS= read -r plugin; do
  repo_url="https://github.com/${plugin}.git"
  destination="${plugin_dir}/${plugin##*/}"

  if [[ -d "${destination}/.git" ]]; then
    echo "==> Updating ${plugin}"
    git -C "$destination" pull --ff-only
  elif [[ -e "$destination" ]]; then
    echo "Error: skipping ${plugin}; ${destination} exists and is not a git checkout." >&2
  else
    echo "==> Cloning ${plugin}"
    git clone --depth 1 "$repo_url" "$destination"
  fi
done

if command -v tmux >/dev/null 2>&1; then
  tmux source-file "$tmux_conf" 2>/dev/null || true
fi

echo "==> tmux plugins are installed in ${plugin_dir}."
