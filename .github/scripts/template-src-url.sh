#!/usr/bin/env bash
set -euo pipefail

file="${1:-.copier-answers.yml}"
# Compare JSON strings so embedded newlines cannot be stripped by the shell.
# Never echo a rejected value: a malformed URL may contain credentials.
repo='jaypee-solutions/wp-plugin-template'
src="$(yq -o=json -I=0 '._src_path' "$file" 2>/dev/null)" || src=''
case "$src" in
  "\"gh:$repo\""|"\"https://github.com/$repo\""|"\"https://github.com/$repo.git\"")
    printf 'https://github.com/%s.git\n' "$repo"
    ;;
  *)
    echo '::error::Expected the JayPee wp-plugin-template GitHub source in .copier-answers.yml.' >&2
    exit 1
    ;;
esac
