# RFC 0001: Decision process

- **Author:** @gabiudrescu
- **Pull request:** #1
- **Status:** Proposed

## Summary

OpenColibri decides by lazy consensus: a proposal passes when nobody objects within 72 hours. This RFC sets the rule, and it passes by the same rule.

## Problem

The org has no written way to decide. On 13.11.2026 a Slack thread asked "Do we enforce DDD in this org?" and "Is there a root repository for RFCs and rules?". Slack loses such a thread in a week, and nobody can tell later what the group decided.

## Proposal

1. **A proposal is a pull request.** An RFC is a pull request in this repo, by `rfcs/README.md`. A change inside one repo is a pull request in that repo.
2. **Silence is consent.** The proposal passes when no maintainer objects within 72 hours after the pull request opens. Then any maintainer may merge it.
3. **An objection carries a reason.** A maintainer objects with a comment that says what is wrong and what would fix it. A "no" with no reason does not stop the clock.
4. **An objection stops the clock.** The author and the maintainer who objects talk in the pull request. When they agree, the author updates the proposal and the 72 hours start again.
5. **A change of mind is a new RFC.** An RFC that passed stays in force until a later RFC replaces it.

A maintainer is a member of the `opencolibri` GitHub org.

## Drawbacks and alternatives

- **72 hours is short for volunteers.** A pull request opened on Friday ends its window on Monday. The Apache Software Foundation uses 72 hours with a larger group, so we start there.
- **A lead decides.** Faster, but every decision then waits for one person.
- **A vote on each RFC.** Clear, but slow, and most proposals do not need it.

## Revisit if

An objection stays open for more than two weeks with no agreement. That case needs a tie-break, and this RFC does not give one yet.

## Unresolved questions

- What breaks a tie when an objection cannot be settled: a majority vote of the maintainers, or the lead of the repo?

## Prior art

[Lazy consensus at the Apache Software Foundation](https://community.apache.org/committers/lazyConsensus.html): "Silence indicates consent", with a usual window of 72 hours.

## Grilling

The draft went through a grilling session with an AI agent. These questions changed it:

- **Who decides: the lead, or the group?** The first draft let the lead decide. The answer: the decision process is itself an RFC, and lazy consensus applies until it passes.
- **How long is the window: 7 days or 72 hours?** The agent proposed 7 days for volunteers. The answer: 72 hours, as at Apache. The weekend problem stays in "Drawbacks".
- **One file per RFC, or one decision table?** One file per RFC, so each debate has its own pull request.
