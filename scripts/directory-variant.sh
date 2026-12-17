#!/usr/bin/env bash
# Builds the "directory" branch, the source the plugin directory lists. The directory accepts
# hooks only from Verified organizations, so DIRECTORY_HOOKS=strip builds main without the hook
# and DIRECTORY_HOOKS=keep makes the branch main as it is. The zip and the Claude Code
# marketplace read main, hook included.
#
# Usage: DIRECTORY_HOOKS=strip|keep scripts/directory-variant.sh [ref]   (ref defaults to origin/main)
# Then: git push -f origin directory
set -euo pipefail

ref="${1:-origin/main}"
hooks="${DIRECTORY_HOOKS:-}"
case "$hooks" in
  strip | keep) ;;
  *)
    echo "DIRECTORY_HOOKS must be strip or keep; nothing is chosen for you" >&2
    exit 2
    ;;
esac
root="$(git rev-parse --show-toplevel)"
work="$(mktemp -d)"
trap 'git -C "$root" worktree remove --force "$work" >/dev/null 2>&1 || true' EXIT

git -C "$root" fetch -q origin main
git -C "$root" worktree add -q --detach "$work" "$ref"
cd "$work"

if [ "$hooks" = keep ]; then
  git -C "$root" branch -f --no-track directory "$ref"
  echo "directory branch now at $(git rev-parse --short "$ref"), main as it is, hook included"
  exit 0
fi

git rm -q -r plugins/tindre/hooks
python3 - <<'PY'
import re
p = "plugins/tindre/skills/tindre/SKILL.md"
s = open(p).read()
s = re.sub(r"\s+The hook stays quiet.*?start from that\.", "", s, flags=re.S)
open(p, "w").write(s)
PY
if grep -rq "hook" plugins/tindre/skills plugins/tindre/commands; then
  echo "a hook is still mentioned in the skill or a command:" >&2
  grep -rn "hook" plugins/tindre/skills plugins/tindre/commands >&2
  exit 1
fi
git add -A
git commit -q -m "directory variant of $(git rev-parse --short "$ref"): no hook"
git branch -f directory HEAD
echo "directory branch now at $(git rev-parse --short HEAD), built from $(git rev-parse --short "$ref")"
