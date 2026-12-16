#!/usr/bin/env bash
# Run from a clean plugin checkout, using the bare clone fetched by the workflow.
set -euo pipefail

mirror="${1:?expected the local template mirror}"
src="$(bash "$(dirname "$0")/template-src-url.sh")"
current="$(yq -r '._commit' .copier-answers.yml)"
latest="$(git -C "$mirror" tag --sort=-version:refname | awk '/^v[0-9]+\.[0-9]+\.[0-9]+$/ {print; exit}')"
if [[ -z "$latest" || ! "$current" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo '::error::Expected a stable vX.Y.Z template tag and a tagged _commit.' >&2
  exit 1
fi
if [[ "$current" == "$latest" ]]; then
  echo "Already on $latest; skipping Copier."
  exit 0
fi

# Copier normalizes gh: and HTTPS to the same .git URL. Both old and new
# templates must come from the local mirror; no network credentials here.
export GIT_CONFIG_COUNT=1
export GIT_CONFIG_KEY_0="url.file://$mirror.insteadOf"
export GIT_CONFIG_VALUE_0="$src"
export GIT_ALLOW_PROTOCOL=file
copier update --defaults --trust --skip-tasks --conflict inline --vcs-ref "$latest"

# Copier can exit successfully with an unresolved merge. Do not stage those
# changes or publish a partial update for somebody else to untangle.
unmerged="$(git ls-files --unmerged)"
rejects="$(find . -name .git -prune -o -name '*.rej' -print)"
if [[ -n "$unmerged" || -n "$rejects" ]] || git grep --untracked -IlE '^(<<<<<<< |>>>>>>> |\|{7} )' -- .; then
  echo '::error::Copier left conflicts or rejects. Apply the update manually and preserve plugin changes.' >&2
  exit 1
fi
if [[ "$(yq -r '._commit' .copier-answers.yml)" != "$latest" ]]; then
  echo '::error::Copier did not record the requested template release.' >&2
  exit 1
fi
echo 'updated=true' >> "$GITHUB_OUTPUT"
