#!/usr/bin/env bash
# git-cleanup.sh — deletes local branches already merged into main/master.
# Run inside a git repo: bash common/git-cleanup.sh

main=$(git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed 's@^refs/remotes/origin/@@')
[ -z "$main" ] && main="main"
git branch --merged "$main" | grep -v "^\*" | grep -v "$main" | xargs -r -n1 git branch -d
echo "Done."
