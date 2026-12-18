#!/usr/bin/env bash
# Adds pull requests to the opencolibri project board and sets their Status:
# "In Progress" while a pull request is a draft, "In Review" once it is ready for review,
# "Done" once it is merged or closed.
# Adds issues to the board with the Status "Todo".
#
# Usage:
#   scripts/set-pr-project-status.sh <pr-node-id> <true|false|closed>   # one pull request (node id, draft or closed)
#   scripts/set-pr-project-status.sh --all-open                  # every open pull request of the org
#   scripts/set-pr-project-status.sh --catch-up-prs              # what the repo workflows miss: pull requests from forks,
#                                                                # and open pull requests not on the board yet
#   scripts/set-pr-project-status.sh --issue <issue-node-id>     # one issue, set to "Todo"
#   scripts/set-pr-project-status.sh --all-open-issues           # every open issue of the org not on the board yet
#
# Needs: GH_TOKEN with read & write access to the org projects and read access to the pull requests and issues.
set -euo pipefail

ORG="${ORG:-opencolibri}"
PROJECT_NUMBER="${PROJECT_NUMBER:-1}"
DRAFT_STATUS="${DRAFT_STATUS:-In Progress}"
READY_STATUS="${READY_STATUS:-In Review}"
CLOSED_STATUS="${CLOSED_STATUS:-Done}"
ISSUE_STATUS="${ISSUE_STATUS:-Todo}"

project="$(gh api graphql -f org="$ORG" -F number="$PROJECT_NUMBER" -f query='
    query($org: String!, $number: Int!) {
        organization(login: $org) {
            projectV2(number: $number) {
                id
                field(name: "Status") {
                    ... on ProjectV2SingleSelectField { id options { id name } }
                }
            }
        }
    }' --jq '.data.organization.projectV2')"

project_id="$(jq -r '.id' <<<"$project")"
field_id="$(jq -r '.field.id' <<<"$project")"
option_id() {
    local id
    id="$(jq -r --arg name "$1" '.field.options[] | select(.name == $name) | .id' <<<"$project")"
    [ -n "$id" ] || { echo "No \"$1\" option in the Status field of project $PROJECT_NUMBER" >&2; exit 1; }
    echo "$id"
}

# Adds the pull request or issue to the board (returns the existing item when it is already there)
# and sets its Status option.
add_with_status() {
    local content_id="$1" option="$2" name="$3" item_id
    item_id="$(gh api graphql -f project="$project_id" -f content="$content_id" -f query='
        mutation($project: ID!, $content: ID!) {
            addProjectV2ItemById(input: {projectId: $project, contentId: $content}) { item { id } }
        }' --jq '.data.addProjectV2ItemById.item.id')"
    gh api graphql -f project="$project_id" -f item="$item_id" -f field="$field_id" -f option="$option" -f query='
        mutation($project: ID!, $item: ID!, $field: ID!, $option: String!) {
            updateProjectV2ItemFieldValue(input: {
                projectId: $project, itemId: $item, fieldId: $field,
                value: {singleSelectOptionId: $option}
            }) { projectV2Item { id } }
        }' > /dev/null
    echo "$content_id: $name"
}

if [ "${1:-}" = --issue ] || [ "${1:-}" = --all-open-issues ]; then
    issue_option="$(option_id "$ISSUE_STATUS")"
    if [ "$1" = --issue ]; then
        [ $# -eq 2 ] || { echo "Usage: $0 --issue <issue-node-id>" >&2; exit 1; }
        add_with_status "$2" "$issue_option" "$ISSUE_STATUS"
        exit 0
    fi
    # Issues already on the board (added by hand, by the project's auto-add workflow or by a repo's workflow)
    # keep their Status.
    gh api graphql --paginate -f q="org:$ORG is:issue is:open archived:false" -f query='
        query($q: String!, $endCursor: String) {
            search(query: $q, type: ISSUE, first: 100, after: $endCursor) {
                pageInfo { hasNextPage endCursor }
                nodes { ... on Issue { id projectItems(first: 100) { nodes { project { id } } } } }
            }
        }' --jq '.data.search.nodes[] | select(.id != null)' |
    jq -r --arg project "$project_id" 'select([.projectItems.nodes[].project.id] | index($project) | not) | .id' |
    while read -r issue_id; do add_with_status "$issue_id" "$issue_option" "$ISSUE_STATUS"; done
    exit 0
fi

draft_option="$(option_id "$DRAFT_STATUS")"
ready_option="$(option_id "$READY_STATUS")"
closed_option="$(option_id "$CLOSED_STATUS")"

set_status() {
    local pr_id="$1" state="$2"
    case "$state" in
        true) add_with_status "$pr_id" "$draft_option" "$DRAFT_STATUS" ;;
        closed) add_with_status "$pr_id" "$closed_option" "$CLOSED_STATUS" ;;
        *) add_with_status "$pr_id" "$ready_option" "$READY_STATUS" ;;
    esac
}

if [ "${1:-}" = --catch-up-prs ]; then
    # The workflow of each repo skips pull requests from forks (they get no secrets) and does not run in the repos
    # without it. Open pull requests from forks follow their draft state; the others are only added when missing, so
    # their Status stays as the repo workflow (or a person) set it. Pull requests from forks closed since yesterday
    # move to Done.
    since="$(date -u -d yesterday +%Y-%m-%d 2>/dev/null || date -u -v-1d +%Y-%m-%d)"
    for q in "org:$ORG is:pr is:open archived:false" "org:$ORG is:pr is:closed archived:false closed:>=$since"; do
        gh api graphql --paginate -f q="$q" -f query='
            query($q: String!, $endCursor: String) {
                search(query: $q, type: ISSUE, first: 100, after: $endCursor) {
                    pageInfo { hasNextPage endCursor }
                    nodes { ... on PullRequest { id isDraft state isCrossRepository projectItems(first: 100) { nodes { project { id } } } } }
                }
            }' --jq '.data.search.nodes[] | select(.id != null)' |
        jq -r --arg project "$project_id" '
            ([.projectItems.nodes[].project.id] | index($project) != null) as $on_board
            | if .state == "OPEN" then select(.isCrossRepository or ($on_board | not)) | "\(.id) \(.isDraft)"
              else select(.isCrossRepository) | "\(.id) closed" end' |
        while read -r pr_id state; do set_status "$pr_id" "$state"; done
    done
elif [ "${1:-}" = --all-open ]; then
    gh api graphql --paginate -f q="org:$ORG is:pr is:open archived:false" -f query='
        query($q: String!, $endCursor: String) {
            search(query: $q, type: ISSUE, first: 100, after: $endCursor) {
                pageInfo { hasNextPage endCursor }
                nodes { ... on PullRequest { id isDraft } }
            }
        }' --jq '.data.search.nodes[] | "\(.id) \(.isDraft)"' |
    while read -r pr_id draft; do set_status "$pr_id" "$draft"; done
else
    [ $# -eq 2 ] || { echo "Usage: $0 <pr-node-id> <true|false|closed> | --all-open | --catch-up-prs | --issue <issue-node-id> | --all-open-issues" >&2; exit 1; }
    set_status "$1" "$2"
fi
