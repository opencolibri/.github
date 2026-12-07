# Agent guidance for OpenColibri

This file is the source of the org-wide block that sits in the `AGENTS.md` of each OpenColibri repo. Edit the block here; the sync job opens a pull request in each repo when it changes (RFC 0003). A repo keeps its own rules outside the block.

<!-- opencolibri:shared:start -->
<!-- Synced from opencolibri/.github/AGENTS.md. Edit the block there; a change here is overwritten. -->
## OpenColibri rules

**Commits and pull requests** carry the human author's name only. Write no AI attribution line: no `Co-Authored-By` line for an AI model and no session link. Write the subject as a conventional prefix and one sentence, for example `feat: Add Romanian to the language switch`.

**Tasks** are GitHub issues. Triage them with the labels `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human` and `wontfix`. An agent picks up only `ready-for-agent` issues.

**Decisions** that touch the whole org are RFCs in `opencolibri/.github/rfcs/`. A decision about the code of one repo is an ADR in `adr/` at the root of that repo; `docs/` stays for the public documentation.

**Words** live in `GLOSSARY.md` at the repo root: one word for one thing. Add a term when you name a new concept, and use the glossary's word in code, docs and issues.

**Skills we recommend**, from [mattpocock/skills](https://github.com/mattpocock/skills):
- `grilling` or `grill-with-docs` before you open an RFC or start a feature: it asks the questions a reviewer would ask.
- `triage` to sort new issues with the labels above.
- `tdd` for a bug fix or a feature: the test goes red first.
- `domain-modeling` to keep `GLOSSARY.md` and the ADRs current.
- `handoff` when you stop mid-task, so the next person or agent can continue.
<!-- opencolibri:shared:end -->
