#!/usr/bin/env bash
# @DESCRIPTION: Exports all n8n workflows to named JSON files, scans them for secrets, then commits and pushes changes to a private Git repo

# first time setup:
# sudo install -d -o "$USER" -g "$(id -gn)" -m 700 /opt/n8n-workflows
# git clone <your-repo-url> /opt/n8n-workflows

set -euo pipefail
repo=/opt/n8n-workflows
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

[[ -d $repo/.git && -w $repo ]] || { echo "error: $repo must be a git clone writable by $(id -un)" >&2; exit 1; }

docker exec n8n rm -rf /tmp/wf
docker exec n8n n8n export:workflow --backup --output=/tmp/wf/
docker cp n8n:/tmp/wf/. "$tmp"

mkdir -p "$repo/workflows"
rm -f "$repo"/workflows/*.json   # so deleted workflows disappear too
for f in "$tmp"/*.json; do
  name=$(jq -r .name "$f" | tr -cs 'A-Za-z0-9\n' '-' | sed 's/^-//; s/-$//' | tr 'A-Z' 'a-z')
  out="$repo/workflows/$name.json"
  [[ -e $out ]] && out="$repo/workflows/$name-$(basename "$f")"   # two workflows, same name
  jq -S 'del(.pinData, .staticData, .shared)' "$f" > "$out"
done

cd "$repo"
gitleaks detect --no-git --source workflows --redact  # any finding stops the script here
git add -A workflows
git diff --cached --quiet -- workflows || git commit -m "n8n workflow backup" -- workflows
git push -q
