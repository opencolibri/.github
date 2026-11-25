# RFC 0001: Decision process

- **Author:** @gabiudrescu
- **Pull request:** #1
- **Status:** Proposed

## Summary

OpenColibri decides by lazy consensus: an RFC passes when nobody objects within 7 days. This RFC sets the rule, and it passes by the same rule.

## Problem

The org has no written way to decide. On 13.11.2026 a Slack thread asked "Do we enforce DDD in this org?" and "Is there a root repository for RFCs and rules?". Slack loses such a thread in a week, and nobody can tell later what the group decided.

## Proposal

1. **A proposal is a pull request.** An RFC is a pull request in this repo, by `rfcs/README.md`. A change inside one repo is a pull request in that repo, and it follows the usual review of that repo, not this process.
2. **Silence is consent.** The RFC passes when no maintainer objects within 7 days after the pull request opens. Then any maintainer may merge it.
3. **An objection carries a reason.** A maintainer objects with a comment that says what is wrong and what would fix it. A "no" with no reason does not stop the clock.
4. **An objection stops the clock.** The author and the maintainer who objects talk in the pull request. When they agree, the author updates the proposal and the 7 days start again.
5. **A change of mind is a new RFC.** An RFC that passed stays in force until a later RFC replaces it.
6. **A vote is the last resort.** When an objection stays open for two weeks with no agreement, any maintainer may call a vote in the pull request. The vote runs 7 days, and the RFC passes when more maintainers vote for it than against it. No maintainer has a special role: a repo has no lead who decides.

A maintainer is a member of the `opencolibri` GitHub org.

## Drawbacks and alternatives

- **7 days is slow.** An RFC waits a week, even when nobody objects. Only RFCs wait: a pull request of code keeps the fast review of its repo.
- **72 hours, as at Apache.** Fast, but short for volunteers with jobs, trips and holidays: a pull request opened on Friday ends its window on Monday. The review of #1 asked for more time.
- **A lead per repo breaks the tie.** Faster, but it gives some maintainers a status the others do not have. The review of #1 asked for consensus between equals.
- **A vote on each RFC.** Clear, but slow, and most proposals do not need it.

## Revisit if

- On 17.02.2027, three months after the window became 7 days, the maintainers check whether 7 days slows the org down, and shorten it if so.

## Prior art

[Lazy consensus at the Apache Software Foundation](https://community.apache.org/committers/lazyConsensus.html): "Silence indicates consent", with a usual window of 72 hours. We use the same rule with a longer window.

## Grilling

The draft went through a grilling session with an AI agent. These questions changed it:

- **Who decides: the lead, or the group?** The first draft let the lead decide. The answer: the decision process is itself an RFC, and lazy consensus applies until it passes.
- **How long is the window: 7 days or 72 hours?** The agent proposed 7 days for volunteers. The first answer was 72 hours, as at Apache. The review of #1 moved it to 7 days for RFCs only.
- **Who breaks a tie: a vote, or the lead of the repo?** The draft left it open. The review of #1 settled it: a maintainer vote after two weeks, and no leads.
- **One file per RFC, or one decision table?** One file per RFC, so each debate has its own pull request.
