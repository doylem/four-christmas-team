#!/usr/bin/env bash
# First run: makes a public repo and turns on GitHub Pages. Later runs: pushes your changes.
set -euo pipefail
cd "$(dirname "$0")"
REPO=four-christmas-team
command -v gh >/dev/null || { echo "Install the GitHub CLI first: brew install gh"; exit 1; }
gh auth status >/dev/null 2>&1 || gh auth login
OWNER=$(gh api user --jq .login)
[ -d .git ] || git init -q -b main
git add -A
git diff --cached --quiet || git commit -qm "Update the game"
if git remote get-url origin >/dev/null 2>&1; then
  git push -u origin main
else
  gh repo create "$REPO" --public --source . --remote origin --push
fi
gh api "repos/$OWNER/$REPO/pages" >/dev/null 2>&1 ||
  gh api -X POST "repos/$OWNER/$REPO/pages" -f 'source[branch]=main' -f 'source[path]=/' >/dev/null
echo "Done. Give it a minute or two, then open: https://$OWNER.github.io/$REPO/"
