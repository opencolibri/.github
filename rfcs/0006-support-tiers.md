# RFC 0006: Two tiers of support, maintainers and supporters

- **Author:** @stlgaits
- **Pull request:** #29
- **Status:** Proposed

## Summary

OpenColibri lists two kinds of backers, in two separate places. **Maintainers**, companies and individuals, do the maintenance and make the decisions. **Supporters**, companies and individuals, back the project in public without giving it time. A supporter is not a maintainer: it has no vote, no priority and no say on a package.

## Problem

The manifesto says that a partner's logo on the site means it shares the work of maintaining the packages. That leaves no place for a company that believes in the project, uses it, or wants to be seen next to it, but has no time to maintain anything.

Example: when we asked agencies to be listed as partners, two of them declined in the same week. Neither doubted the project. Both said they had no capacity to take part now, and that being listed would be a lie. One feared that its involvement would do more harm than good. Both wanted to keep the door open and to follow the project. With one tier, the answer to "can we list you?" is yes or no, and we lose the ones who say no for lack of time.

The opposite risk is just as real. A well-known company name reassures the stores and the individuals who adopt a package, but in many projects the maintenance rests on one person behind that name. A logo wall that does not tell who does the work hides the bus factor that the manifesto wants to remove.

## Proposal

1. **Two tiers, listed apart.** Maintainers and supporters appear in two separate lists, in the README of the org and on the site. A logo is never shown without its tier.
2. **A maintainer does the work.** A maintainer is a person who reviews, fixes, releases or decides on at least one package, whatever their company. Individuals are listed by name. A company is listed as a maintainer only while at least one of its people is an active maintainer, and the list shows who. When the last one stops, the company moves to supporters, or off the list if it prefers.
3. **A supporter backs the project in public.** A supporter is a company or an individual that asks to be listed, and agrees to say publicly that it supports OpenColibri. It owes no time and no money.
4. **A supporter has no influence.** It has no vote in an RFC, no priority on an issue or a release, and no seat on a package. This is rule 8 of the manifesto, "No paid influence", applied to this tier. A supporter that gives money is still a supporter.
5. **Moving up is by the work.** A person from a supporter who does maintenance work becomes a maintainer like anyone else, by the rules of the manifesto. Their company then appears in both lists.
6. **Listing is by consent.** Nobody is listed without asking first, and anybody may leave a list at any time, with no reason to give.
7. **The manifesto follows.** When this RFC passes, the section "How to take part" of the manifesto says that a partner is a maintainer company, as in point 2, and describes the supporter tier.

## Drawbacks and alternatives

- **A supporter list can turn into a logo wall.** Names that do nothing may look like more weight than the project has. The two separate lists, and the rule that a supporter has no influence, answer this, but only if we keep the lists apart on the site as well.
- **Two tiers need someone to keep them honest.** A company listed as a maintainer after its last maintainer left misleads people. Point 2 asks for a named person per company, and the list can be checked once or twice a year.
- **One tier, with a commitment to maintain.** Clean and honest, and it is the current manifesto. It loses the companies that cannot give time, and the reassurance their names bring to adopters.
- **Three tiers, with paid sponsors apart.** Common in foundations. Too heavy for a young org with no legal entity or budget, and it invites the paid influence that rule 8 forbids. It can come later as another RFC.
- **No list of companies, individuals only.** Avoids the logo wall, but a store owner weighing a package often looks first at the companies behind it.

## Revisit if

- Six months after this RFC passes, the maintainers check whether the supporter list brought in people who later became maintainers, or only names.
- The org takes money, or a foundation or a legal entity: sponsors may then need their own tier.

## Unresolved questions

- **Words.** The manifesto says "partner". Is a partner only a maintainer company, as proposed here, or do both tiers use it? "Supporter" is a working name.
- **What does a supporter say in public?** A sentence on the site, a use case, a quote, or only its logo?
- **Individuals as supporters.** Do they need a list, or is a star or a thank-you enough?
- **How is a company's maintainer link checked?** A named contact per company, or the commit history of the org?
- **Who adds and removes names?** Any maintainer by pull request, or a task for the private `admin` repo of [RFC 0005](0005-admin-repo.md)?

## Prior art

Issue [#17](https://github.com/opencolibri/.github/issues/17) gathers how other groups define what a partner commits to, among them Mage-OS, the PHP Foundation, Commonhaus and the Apache Software Foundation. This RFC should take its findings in once they are posted.

## Grilling

No grilling session has been run on this draft yet. It comes from a team discussion, and the questions above are the ones it still has to answer.
