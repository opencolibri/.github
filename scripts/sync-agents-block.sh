#!/usr/bin/env bash
# Copies the shared block of AGENTS.md (between the opencolibri:shared markers)
# into the AGENTS.md of each target repo, and opens or updates one pull request per repo.
#
# Usage:
#   scripts/sync-agents-block.sh                 # sync every repo in scripts/agents-block-repos.txt
#   DRY_RUN=1 scripts/sync-agents-block.sh       # print the new AGENTS.md of each repo, push nothing
#   LOCAL_DIR=../ DRY_RUN=1 scripts/sync-agents-block.sh   # read the repos from local clones
#
# Needs: GH_TOKEN with contents and pull-request write access to the target repos.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SOURCE="$ROOT/AGENTS.md"
REPOS_FILE="$ROOT/scripts/agents-block-repos.txt"
START='<!-- opencolibri:shared:start -->'
END='<!-- opencolibri:shared:end -->'
BRANCH='sync/agents-shared-block'

block="$(awk -v s="$START" -v e="$END" '$0==s{f=1} f{print} $0==e{f=0}' "$SOURCE")"
[ -n "$block" ] || { echo "No shared block in $SOURCE" >&2; exit 1; }
export BLOCK="$block"   # awk reads it from ENVIRON: a -v value cannot hold line breaks in BSD awk

# Prints the target file with the block replaced, or inserted after the first heading when absent.
merge() {
    local file="$1"
    if grep -qF "$START" "$file"; then
        awk -v s="$START" -v e="$END" '
            $0==s {print ENVIRON["BLOCK"]; skip=1; next}
            $0==e {skip=0; next}
            !skip {print}' "$file"
    else
        awk 'NR==1 {print; print ""; print ENVIRON["BLOCK"]; next} {print}' "$file"
    fi
}

work="$(mktemp -d "${TMPDIR:-/tmp}/agents-sync.XXXXXX")"
trap 'rm -rf "$work"' EXIT

while read -r repo; do
    [ -z "$repo" ] || [[ "$repo" == \#* ]] && continue
    name="${repo#*/}"
    if [ -n "${LOCAL_DIR:-}" ]; then
        dir="$LOCAL_DIR/$name"
    else
        dir="$work/$name"
        gh repo clone "$repo" "$dir" -- --quiet --depth=1
    fi
    target="$dir/AGENTS.md"
    [ -f "$target" ] || { echo "skip $repo: no AGENTS.md"; continue; }

    merge "$target" > "$work/$name.new"
    if cmp -s "$target" "$work/$name.new"; then
        echo "ok   $repo: block is current"
        continue
    fi
    if [ -n "${DRY_RUN:-}" ]; then
        echo "diff $repo:"
        diff -u "$target" "$work/$name.new" || true
        continue
    fi

    cp "$work/$name.new" "$target"
    git -C "$dir" switch -q -C "$BRANCH"
    git -C "$dir" commit -q -am "docs: Sync the OpenColibri rules in AGENTS.md"
    git -C "$dir" push -q --force origin "$BRANCH"
    if ! gh pr view "$BRANCH" -R "$repo" >/dev/null 2>&1; then
        gh pr create -R "$repo" --head "$BRANCH" \
            --title "docs: Sync the OpenColibri rules in AGENTS.md" \
            --body "This pull request copies the shared block of \`opencolibri/.github/AGENTS.md\` into this repo (RFC 0003). Only the lines between the \`opencolibri:shared\` markers change."
    fi
    echo "pr   $repo"
done < "$REPOS_FILE"
