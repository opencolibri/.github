# RFC 0004: Two-factor authentication

- **Author:** @gabiudrescu
- **Pull request:** #8
- **Status:** Passed on 2026-12-03

## Summary

Every member of `opencolibri` keeps two-factor authentication (2FA) on in their GitHub account, and every account outside GitHub that publishes our code does too. We enforce it now: an owner turns on the org setting "Require two-factor authentication".

## Problem

Every member of the org is an admin. One stolen password is enough to push to `main` of `starter`, which has no branch protection, and from there to every shop that installs our packages. GitHub does not require 2FA in the org today (org setting "Require two-factor authentication": off).

## Proposal

1. An owner turns on the org setting "Require two-factor authentication" now. Nobody loses access today: all members have 2FA on (checked on 13.11.2026).
2. Each member keeps 2FA on for their GitHub account. A passkey or an authenticator app is better than SMS.
3. Each account that publishes our code keeps 2FA on too: Packagist, and any other service that releases our packages.
4. A new member turns on 2FA before they get access. With the setting on, GitHub blocks the org resources for a member without 2FA until they turn it on.

## Drawbacks and alternatives

- **Recommend it, and enforce it later.** Cheap today, because everybody already uses 2FA. But the setting then waits for somebody to remember it, and the risk comes with the first member who does not use 2FA.
- **Do nothing.** Same risk, with no rule at all.
- **Drawback of the setting:** a new contributor without 2FA cannot reach the org repos until they turn it on. An outside collaborator without 2FA loses access to the org repos: [GitHub docs](https://docs.github.com/en/organizations/keeping-your-organization-secure/managing-two-factor-authentication-for-your-organization/requiring-two-factor-authentication-in-your-organization).

## Revisit if

Never. The setting stays on, with no condition that turns it off.

## Prior art

- Since March 2023, GitHub requires 2FA from contributors such as org owners and authors of releases or packages, and strongly recommends it to everybody else: [docs](https://docs.github.com/en/authentication/securing-your-account-with-two-factor-authentication-2fa/about-mandatory-two-factor-authentication).

## Grilling

- **Ask or require?** Require, and turn the setting on now. All members already use 2FA, so nobody loses access today.
