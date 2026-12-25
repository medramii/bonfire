#!/usr/bin/env bash
# Prints the routing rule when a bonfire config turns it on. The repo setting beats the user setting.
# Only the word on/off is read from a config, so a repository cannot inject text.
dir=${CLAUDE_PROJECT_DIR:-$PWD}
root=$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null) || root=$dir
setting() { [ -f "$1" ] && sed -nE 's/^routing:[[:space:]]*(on|off)([[:space:]].*)?$/\1/p' "$1" | head -n1; }
state=$(setting "$root/.bonfire/config.md")
[ -n "$state" ] || state=$(setting "$HOME/.bonfire/config.md")
[ "$state" = on ] && cat "$(dirname "$0")/../shared/routing.md"
exit 0
