# RFCs

An RFC (request for comments) is how OpenColibri makes a decision that touches more than one repo or more than one person: a rule, a process, an architecture choice.

## How an RFC passes

1. Copy `0000-template.md` to `NNNN-short-title.md`, with the next free number.
2. Open a pull request with the file. The pull request is the debate.
3. The RFC passes by the process in [RFC 0001](0001-decision-process.md). When it passes, a maintainer merges the pull request. The merge is the decision.
4. A closed pull request is a rejected RFC. It stays on GitHub as the record.

A small change inside one repo needs no RFC: open a pull request in that repo.

## The ledger

| RFC | Title | Status | Decided on |
|---|---|---|---|
| [0001](0001-decision-process.md) | Decision process | Proposed | - |
| [0003](0003-agent-rules.md) | Agent rules | Proposed | - |
| [0004](0004-two-factor-authentication.md) | Two-factor authentication | Passed | 2026-12-03 |
| [0005](0005-admin-repo.md) | A private repo for admin work | Passed | 2026-11-17 |
| [0006](0006-support-tiers.md) | Two tiers of support | Proposed | - |
