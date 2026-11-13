# RFC 0004: Two-factor authentication

- **Author:** @gabiudrescu
- **Pull request:** #8
- **Status:** Proposed

## Summary

Every member of `opencolibri` keeps two-factor authentication (2FA) on in their GitHub account, and every account outside GitHub that publishes our code does too. Today this is a strong recommendation; we turn on the org setting that enforces it when the revisit condition below happens.

## Problem

Every member of the org is an admin. One stolen password is enough to push to `main` of `colibri-starter`, which has no branch protection, and from there to every shop that installs our packages. GitHub does not require 2FA in the org today (org setting "Require two-factor authentication": off).

## Proposal

1. Each member keeps 2FA on for their GitHub account. A passkey or an authenticator app is better than SMS.
2. Each account that publishes our code keeps 2FA on too: Packagist, and any other service that releases our packages.
3. A new member turns on 2FA before they get access.

## Drawbacks and alternatives

- **Enforce it now in the org settings.** GitHub then removes every member without 2FA at once. Today nobody would go: all members have 2FA on (checked on 13.11.2026). We still start with a recommendation, so that no new contributor loses access by surprise.
- **Do nothing.** Cheap today, because everybody already uses 2FA. The risk comes with the first member who does not.

## Revisit if

A member without 2FA joins the org, or the org gives write access to people who are not admins. Then we turn on the org setting.

## Prior art

- Since March 2023, GitHub requires 2FA from contributors such as org owners and authors of releases or packages, and strongly recommends it to everybody else: [docs](https://docs.github.com/en/authentication/securing-your-account-with-two-factor-authentication-2fa/about-mandatory-two-factor-authentication).

## Grilling

- **Ask or require?** Ask and strongly recommend, since all members already use 2FA.
