#!/usr/bin/env bash
# Builds the plugin directory's copy of the plugin into the "directory" branch: main without the
# hook, since the directory accepts hooks only from Verified organizations. The zip and the Claude
# Code marketplace keep reading main, hook included.
#
# Usage: scripts/directory-variant.sh [ref]   (ref defaults to origin/main)
# Then: git push origin directory
set -euo pipefail

ref="${1:-origin/main}"
root="$(git rev-parse --show-toplevel)"
work="$(mktemp -d)"
trap 'git -C "$root" worktree remove --force "$work" >/dev/null 2>&1 || true' EXIT

git -C "$root" fetch -q origin main
git -C "$root" worktree add -q --detach "$work" "$ref"
cd "$work"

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
