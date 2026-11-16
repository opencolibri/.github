# RFC 0002: Pragmatic domain modeling

- **Author:** @Prometee
- **Pull request:** #12
- **Status:** Proposed

## Summary

OpenColibri does not require every repository or package to use Domain-Driven Design (DDD). Use domain modeling where code owns meaningful business rules; keep integration, workflow, configuration, and content code simple when it does not. Where useful, document a package's scope and vocabulary close to its code without requiring full DDD.

## Problem

Issue [#11](https://github.com/opencolibri/.github/issues/11) asks whether OpenColibri enforces DDD. Without an explicit answer, contributors may either add DDD layers to code with no domain invariants or avoid useful domain modeling where those invariants do exist.

The seven packages in [`colibri-starter/src/`](https://github.com/opencolibri/colibri-starter/tree/main/src) have different responsibilities. For example, Core provides shared Castor/Sylius services and extension points, Datasets ships demo catalog data, and Import orchestrates catalog import and AI enrichment. Calling all three “DDD packages” would confuse package boundaries with domain boundaries.

## Proposal

1. **DDD is not an organization-wide requirement.** A package, repository, or directory is not a bounded context just because it has a name or its own Composer package.
2. **Use domain modeling when it earns its cost.** When code owns business language and invariants, keep those rules with the model that owns them. Use entities, value objects, aggregates, repositories, and domain services only when they clarify those rules; do not add empty layers or ceremonial interfaces.
3. **Keep non-domain work direct.** Castor tasks, framework and vendor integrations, deployment configuration, theme assets, and static datasets may use straightforward functions, services, DTOs, and configuration. They do not need a domain layer by default.
4. **Treat current package boundaries as distribution and capability boundaries, not a DDD classification:**
   - **Core:** shared Castor/Sylius services, utilities, and extension points.
   - **Datasets:** packaged demo catalog content and media.
   - **Import:** import workflows, integration code, and transfer objects.
   - **Menu:** admin-menu tasks.
   - **Plugins:** plugin installation and removal integrations.
   - **Themes:** theme assets and setup tasks.
   - **Upsun:** deployment configuration and related tasks.
5. **Make domain boundaries explicit when they emerge.** If a package starts owning durable business rules, contributors should name the domain concepts and explain the boundary in the relevant design or pull request. They may organize that code around the domain, but no particular directory layout or full DDD stack is mandated.
6. **Keep useful context near the code.** Where it adds clarity, maintain a lightweight `context.md` in the package, close to its code. Describe what the package owns and does not own, and define the terms contributors need to use consistently. Keep it proportional to the package and update it as its responsibilities or vocabulary change; it does not imply a bounded context or require tactical DDD.

Packages may exclude `context.md` from Composer distribution archives by marking its repository-relative path with `export-ignore` in `.gitattributes`, provided the archive generator honors that attribute. This does not necessarily exclude it from Composer installations made from source, which can include the repository files.

This is a rule about choosing the simplest structure that protects the behavior we own. It does not prohibit DDD, nor does it require refactoring existing packages to adopt or reject it.

## Drawbacks and alternatives

- **Require DDD in every package:** consistent vocabulary, but it would impose domain layers on data bundles and integration tooling where they add ceremony without protecting business rules.
- **Prohibit DDD:** simpler default, but it would make the rule too rigid if OpenColibri later owns more complex domain behavior.
- **Decide package by package:** flexible, but leaves contributors without a shared default. This proposal sets the default and leaves room for justified domain modeling.

## Revisit if

Revisit this RFC when an OpenColibri package becomes the source of truth for substantial business rules, or when contributors repeatedly disagree about whether a package boundary represents a domain boundary.

## Prior art

- Martin Fowler, [Domain-Driven Design](https://martinfowler.com/bliki/DomainDrivenDesign.html): domain modeling is centered on the business domain and its language.
- Microsoft, [Domain analysis for microservices](https://learn.microsoft.com/en-us/azure/architecture/microservices/model/domain-analysis): domain boundaries are derived from business capabilities, not deployment or repository boundaries.

## Grilling

- **Does “no DDD requirement” mean “do not use DDD”?** No. The proposal now says to use it where meaningful business rules justify it.
- **Are the seven Composer packages bounded contexts?** Not by default. The proposal distinguishes current distribution/capability boundaries from domain boundaries.
- **Does this require a refactor of `colibri-starter`?** No. The rule guides future choices and does not require changing existing code.
- **Does a package `context.md` require DDD or disappear from every Composer installation?** No. It is a lightweight aid where useful; `export-ignore` can exclude it from distribution archives that honor the attribute, but source installations may still contain it.
