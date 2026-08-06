#!/usr/bin/env bash

set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
destination="$HOME/.config/fastfetch"
timestamp="$(date +%Y%m%d-%H%M%S)"

mkdir -p "$destination"

backup_file() {
  local file="$1"
  if [[ -f "$destination/$file" ]]; then
    cp -f "$destination/$file" "$destination/$file.backup-$timestamp"
  fi
}

backup_file config.jsonc
backup_file render-info

install -m 0644 "$repo_dir/config.jsonc" "$destination/config.jsonc"
install -m 0755 "$repo_dir/render-info" "$destination/render-info"

if [[ -f "$repo_dir/roxy-ff.png" ]]; then
  install -m 0644 "$repo_dir/roxy-ff.png" "$destination/roxy-ff.png"
elif [[ -f "$HOME/Downloads/roxy-ff.png" ]]; then
  install -m 0644 "$HOME/Downloads/roxy-ff.png" "$destination/roxy-ff.png"
elif [[ ! -f "$destination/roxy-ff.png" ]]; then
  printf 'Logo not found. Put roxy-ff.png in %s\n' "$destination" >&2
fi

printf '\nInstalled to %s\n' "$destination"

if ! command -v fastfetch >/dev/null 2>&1; then
  printf 'fastfetch is not installed yet. Add it to your NixOS packages.\n'
fi

if ! command -v playerctl >/dev/null 2>&1; then
  printf 'playerctl is optional, but required for Now Playing.\n'
fi

printf 'Run: fastfetch\n'
