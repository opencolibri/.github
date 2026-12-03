# RFC 0003: Agent rules

- **Author:** @gabiudrescu
- **Pull request:** #2
- **Status:** Proposed

## Summary

One block of rules for AI agents sits in the `AGENTS.md` of every OpenColibri repo, the same text everywhere. A job in this repo keeps the copies equal. The block also points people and agents to a few shared practices: triage labels, a glossary, ADRs, and skills from [mattpocock/skills](https://github.com/mattpocock/skills).

## Problem

Each repo writes its agent rules alone, so the rules drift. Example: the former website repo, `starter-website`, forbade AI attribution lines in commits (pull request #9), and `starter/AGENTS.md` does not, so an agent in `starter` adds them.

## Proposal

1. **One shared block.** `AGENTS.md` in this repo holds the block, between the markers `<!-- opencolibri:shared:start -->` and `<!-- opencolibri:shared:end -->`. The block is the rule; this RFC does not copy it.
2. **A sync pull request, never a red build.** When the block changes on `main`, the workflow `sync-agents-block.yml` runs `scripts/sync-agents-block.sh`. The script replaces only the lines between the markers in each repo of `scripts/agents-block-repos.txt` and opens one pull request per repo. When a repo has no block yet, the script inserts it under the title. The lines of a repo outside the block stay its own.
3. **Which repos.** `starter` and `starter-skeleton`. The other `starter-*` repos are package repos and are left out: the split job overwrites them from `starter`.
4. **Decisions have two homes.** A decision for the whole org is an RFC here. A decision about the code of one repo is an ADR in `adr/` at the root of that repo. `docs/` stays for the public documentation, because the docs site publishes every file under `starter/docs/`.
5. **Setup of the skills.** A maintainer runs `setup-matt-pocock-skills` once in `starter` and `starter-skeleton`, with the default triage labels and `adr/` as the ADR folder. The skill writes its files to `docs/agents/` and points to them from an `## Agent skills` section in `AGENTS.md`. Move the folder to `agents/` at the repo root and change the paths in that section, for the reason in point 4: the other skills find the files through those paths.
6. **The token is a GitHub App of the org.** An org owner creates the app with write access to contents and pull requests, and installs it on `starter` and `starter-skeleton` only. The workflow gets a short-lived token from the app on each run. The owner who creates the app adds it to `accounts.md` in `opencolibri/admin`, with a backup person, as RFC 0005 asks.

To test the script without writing anything: `LOCAL_DIR=<folder with the clones> DRY_RUN=1 scripts/sync-agents-block.sh`.

## Drawbacks and alternatives

- **The org owns about 60 lines of shell.** The ready-made sync actions (`BetaHuhn/repo-file-sync-action`, `netlify/file-sync-action`) copy whole files only, and a whole-file copy would erase the rules of each repo.
- **A CI check instead of a sync.** A check that fails on a stale block turns every open pull request red after each edit here.
- **Copies by hand.** With 2 repos it works, until somebody forgets one.
- **The personal token of a maintainer instead of an app.** It is quicker to set up, but the job stops when that person leaves or the token expires: the risk that RFC 0005 names for `SPLIT_TOKEN`.

## Revisit if

The org has more than 10 repos with their own `AGENTS.md`, or a ready-made action learns to sync a block.

## Prior art

- [AGENTS.md](https://agents.md): one file per repo that coding agents read.
- [mattpocock/skills](https://github.com/mattpocock/skills): the triage labels and the skills that the block recommends.
