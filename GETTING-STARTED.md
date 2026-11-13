# Getting started

Your first contribution to OpenColibri, in about an hour. You need Docker with Compose and [Castor](https://castor.jolicode.com/getting-started/installation/).

## 1. Run a shop

```bash
git clone --depth=1 https://github.com/opencolibri/starter-skeleton.git my-shop
cd my-shop
castor sylius:init
```

`castor sylius:init` asks a few questions, then builds and starts a Sylius shop. Play with it: switch the theme with `castor sylius:theme:setup volt`, add a plugin with `castor sylius:add`.

## 2. Pick an issue

Open the [good first issues](https://github.com/search?q=org%3Aopencolibri+label%3A%22good+first+issue%22+state%3Aopen&type=issues) of the org. Comment on the issue that you take it, so that nobody does the same work twice.

## 3. Grill your plan

Before you write code, write your plan in a comment on the issue: what you change and how you will test it. Then let an AI agent grill it: the `grilling` skill from [mattpocock/skills](https://github.com/mattpocock/skills) asks the questions a reviewer would ask, one round at a time, each with a recommended answer. Update the comment with what changed.

## 4. Open a pull request

Clone [`colibri-starter`](https://github.com/opencolibri/colibri-starter) for a package, or the repo of the issue. Its `AGENTS.md` and `docs/contributing/` tell you, and your agent, how to run it. Then follow [CONTRIBUTING.md](CONTRIBUTING.md).

Stuck? Ask in the issue. A question there helps the next person too.
