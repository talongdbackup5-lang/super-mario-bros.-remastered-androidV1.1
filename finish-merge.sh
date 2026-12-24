#!/bin/sh
# Run from the port repo, on a new branch, with a clean working tree.
# Usage: sh finish-merge.sh /path/to/smb1r-android-merge-steps-1-6.zip
set -e
zip="$1"
git rev-parse --verify -q MERGE_HEAD >/dev/null || git merge --no-commit --no-ff 1.1-stable || true
git rev-parse --verify -q MERGE_HEAD >/dev/null || { echo "Merge did not start"; exit 1; }
unzip -o "$zip"
git rm -rqf --ignore-unmatch Resources/Locale addons/discord-rpc-gd/nodes/Debug.tscn addons/discord-rpc-gd/restart_window.tscn
unzip -Z1 "$zip" | while IFS= read -r f; do git add -- "$f"; done
left=$(git diff --name-only --diff-filter=U)
if [ -n "$left" ]; then echo "Still conflicted:"; echo "$left"; exit 1; fi
echo "No conflicts left. Test in Godot, then: git commit"
