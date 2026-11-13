# RFC 0005: A private repo for admin work

- **Author:** @gabiudrescu
- **Pull request:** #9
- **Status:** Proposed

## Summary

We create a private repo, `opencolibri/admin`, for the work that only admins do: the list of accounts and secrets the org depends on, and admin tasks as issues. Code, rules and debates stay public.

## Problem

The org depends on accounts that nobody has written down. Example: `colibri-starter` holds two secrets, `SPLIT_TOKEN` and `DOCS_DISPATCH_TOKEN`. Each is a token of one person's account, and the repo does not say whose. If that person leaves or the token expires, the split and the docs build stop, and nobody knows where to look.

Admin tasks have no home either. Example: the 7 read-only `starter-*` repos have issues on, so a person can file an issue there that nobody reads. Turning that off is an admin decision, too small for an RFC and wrong for a public repo of code.

## Proposal

1. `opencolibri/admin` is a private repo. Every org owner can read and write it.
2. `accounts.md` lists every account, secret and domain the org depends on: where it lives, what uses it, who can reach it, and a backup person. It names people, never passwords.
3. Branch rulesets live there as JSON files, ready to apply to a repo.
4. An admin task is an issue in that repo. A decision that changes how contributors work is still an RFC here.

## Drawbacks and alternatives

- **The list in this public repo.** Everybody sees it, but it tells an attacker whose account to target.
- **A shared password manager.** It stores the secrets themselves, which is better for handover. It does not hold tasks, and it costs money or an approval for an open-source plan. It can come next to this repo, not instead of it.
- **No list.** Fine while one person holds every account; that is the risk we want to remove.

## Revisit if

The org adopts a shared password manager with notes, or a foundation takes over the accounts.

## Grilling

- **Public `.github` or a private repo?** Private: the list says whose account holds which token.
