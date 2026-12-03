#!/usr/bin/env bash
# Creates or updates the triage labels in every repo of the org that has issues on.
# GitHub's default labels, such as "good first issue", stay as they are.
# Usage: scripts/create-labels.sh   (needs gh with admin rights on the org)
set -euo pipefail

ORG=opencolibri
labels=(
    "needs-triage|d4c5f9|Nobody has looked at it yet"
    "needs-info|fbca04|Waits for an answer from the reporter"
    "ready-for-agent|0e8a16|Fully specified: an AI agent can do it"
    "ready-for-human|1d76db|Needs a person: a judgement, a design, an access"
    "wontfix|ffffff|We decided not to do it"
)

for repo in $(gh repo list "$ORG" --limit 100 --no-archived --json name,hasIssuesEnabled --jq '.[] | select(.hasIssuesEnabled) | .name'); do
    for entry in "${labels[@]}"; do
        IFS='|' read -r name color description <<< "$entry"
        gh label create "$name" -R "$ORG/$repo" --color "$color" --description "$description" --force
    done
    echo "labels set in $ORG/$repo"
done
