# Contributing to OpenColibri

Thank you for helping. This page applies to every OpenColibri repo that has no `CONTRIBUTING.md` of its own. New here? Start with [GETTING-STARTED.md](GETTING-STARTED.md).

## Where things go

| You want to… | Go to |
|---|---|
| Report a bug or propose a change in a package | An issue in [`colibri-starter`](https://github.com/opencolibri/colibri-starter). The `starter-*` repos are read-only copies: issues and pull requests there are not merged |
| Change the website or the docs site | [`starter`](https://github.com/opencolibri/starter) |
| Change the project template | [`starter-skeleton`](https://github.com/opencolibri/starter-skeleton) |
| Propose a rule or a process for the whole org | An RFC in this repo: see [`rfcs/README.md`](rfcs/README.md) |

## Issues

Write an issue so that anybody can pick it up without a call: the problem, what we already know, and when it is done. The issue form asks for these three.

A maintainer sorts each new issue with one label:

| Label | Meaning |
|---|---|
| `needs-triage` | Nobody has looked at it yet |
| `needs-info` | Waits for an answer from the reporter |
| `ready-for-agent` | Fully specified: an AI agent can do it |
| `ready-for-human` | Needs a person: a judgement, a design, an access |
| `wontfix` | We decided not to do it |

## Pull requests

1. Fork the repo, or branch if you are a maintainer.
2. Make one change per pull request.
3. Write the commit subject as a conventional prefix and one sentence: `feat: Add Romanian to the language switch`, `fix(ci): Ignore the advisories of the Symfony packages`.
4. Run the checks that the repo's CI runs. For `colibri-starter`, the guide is in [`docs/contributing/`](https://github.com/opencolibri/colibri-starter/tree/main/docs/contributing).
5. Open the pull request. Say what changed and why; add a screenshot when it is visible.

Commits and pull requests carry the name of the human author only, with no AI attribution line.

## Licence

The code is under the MIT licence. By opening a pull request, you agree that your contribution is under the same licence.
