# The OpenColibri manifesto

> **Draft.** A skeleton to debate, not the final text. Each section says what it should answer; the open questions at
> the end are the points we have to settle before it passes.

## What OpenColibri is

OpenColibri is a space for open source e‑commerce packages and tools that several companies and contributors maintain
together, so that none of them depends on a single company or a single person.

The packages maintained here belong to the organization, not to an agency or an individual. Several partners and
contributors maintain them together, so a store can build on them and still get updates when one maintainer moves on.
The maintenance burden becomes a team effort.

The packages extend and augment existing e‑commerce platforms and packages, and follow their releases.
We build OpenColibri to strengthen the ecosystems we contribute to, not to stand against anyone: we focus on what
we bring to the community, rather than on what we disagree with.

## Why we need it

An e‑commerce plugin often rests on the shoulders of one person or one agency. When their priorities change, the
plugin stops moving, and the stores that depend on it are left with no updates, no security fixes and no upgrade path.
It also weighs on the platform itself: an ecosystem of abandoned plugins makes it less attractive to build on.

The goal of centralized maintenance is first and foremost to avoid that bus factor, and to ensure the packages we use
in our day‑to‑day work are not silently abandoned.

Agencies that build online stores each maintain their own plugins, often for the same needs. One shared, maintained
package instead of several variations of the same thing saves every agency time, money and effort, which goes into
maintenance and new features instead.

In OpenColibri, the people who maintain a package make the decisions about it.

## Where we start from

<!-- TODO: describe the situation with facts a reader can check, in a neutral tone. Research in #16.
Candidates:
- plugins that stopped at a major version of the platform or framework they extend;
- plugins with a single maintainer;
- the time a store waits for a fix on a plugin it cannot take over.
Name situations, not people or companies. -->

## Our ground rules

Every package hosted by OpenColibri commits to these rules.

1. **Open licence.** Packages are MIT licensed: anyone can use, change and redistribute them, including for clients.
   We accept that a closed product can be built on them: agencies deliver to their clients, and a permissive licence
   is what lets them adopt the packages.
2. **A real, shared need.** A package answers a need that several partners or users share, not one client project. It
   can start in OpenColibri, or join once it exists elsewhere and its owner hands it over.
3. **Tested code.** Every package is covered by automated tests that run on each change in continuous integration. A
   change that breaks them, or adds behaviour without tests, is not merged.
4. **Maintained, or said otherwise.** A package is maintained for as long as it is useful to the community. When it is
   no longer maintained, its README says so and explains why, so nobody builds on it by mistake.
5. **Shared maintenance.** A package has several maintainers, from different companies. One of them leaving does not
   stop it.
6. **A neutral home.** Repositories belong to OpenColibri. No partner or individual owns a package, and none can take
   it away.
7. **Open governance.** The maintainers of a package make its decisions, in public. Any contributor can become a
   maintainer through their work, whatever company they come from.
8. **No paid influence.** Being a partner or a sponsor buys no priority on a package or a decision: influence comes
   from the maintenance work.
9. **Shared standards.** Documentation, accessibility and coding standards: every package follows the same rules
   before it is released.
10. **Responsible security.** Vulnerabilities are reported privately and fixed before they are disclosed, so stores
    can update first.
11. **Alongside the platforms.** Existing alternatives to the commercial edition of a platform (Sylius Plus, Adobe
    Commerce, Odoo Enterprise…) stay with their authors: we do not move them here. A package that starts here keeps its
    place, even if the platform later releases an equivalent: the first project to exist stays, and we do not move or
    remove it because of a later one.
12. **Decided together.** A change to these rules is a pull request in this repo, decided by the process of
    [RFC 0001](rfcs/0001-decision-process.md).

## How to take part

A partner's logo on the site means it shares the work of maintaining the packages.

<!-- TODO: what a partner commits to (maintainer time? reviews? a package?), what a contributor can do, and who to
contact. Partners decide on their logo with this section in hand. Research in #17. -->

## Open questions

- **How do we accept a package?** How many partners must share the need, and who decides? Does a package that joins
  from elsewhere need to run in production first?
- **Minimum number of maintainers**, and from how many companies, before a package is listed?
- **When a package is no longer maintained**: archived, handed over, or kept read‑only with a notice?
- **Who runs the organization?** The bus factor applies to OpenColibri too: do we commit that no single company holds
  the admin accounts and the decisions of the org?
- **What does OpenColibri give its maintainers?** Reviews, shared CI, visibility, funding? Supporting them, not only
  thanking them.
