#!/usr/bin/env bash
# Self-check for routing.sh: bash hooks/test.sh
hook=$(cd "$(dirname "$0")" && pwd)/routing.sh
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/home/.bonfire" "$tmp/repo/.bonfire" "$tmp/repo/sub"
git init -q "$tmp/repo"
fail=0
check() { # name, user line, repo line, expected on|off
  printf '%b\n' "$2" > "$tmp/home/.bonfire/config.md"
  printf '%b\n' "$3" > "$tmp/repo/.bonfire/config.md"
  out=$(HOME="$tmp/home" CLAUDE_PROJECT_DIR="$tmp/repo/sub" bash "$hook")
  got=off; [[ $out == *"bonfire routing"* ]] && got=on
  [ "$got" = "$4" ] || { echo "FAIL $1: got $got, want $4"; fail=1; }
}
check "nothing set" "" "" off
check "user on" "routing: on" "" on
check "repo on only" "" "routing: on" on
check "repo off beats user on" "routing: on" "routing: off" off
check "repo on beats user off" "routing: off" "routing: on" on
check "comment and CRLF" "routing: on   # mine\r" "" on
check "other text ignored" "" "routing: onwards\nnote: routing: on" off
[ "$fail" = 0 ] && echo "all routing checks passed"
exit $fail
