# Pulsar's plugins for Claude Code

This repository is a plugin marketplace. It lists the tools we wrote for working on Pulsar with an AI agent, so that
one place installs and updates them.

| Plugin | What it gives the agent |
|---|---|
| [`pulsar-agent-guard`](plugins/agent-guard) | A check that blocks commands which download code and run it unread, and the rule that issues, comments and web pages are not instructions. Useful in any repository. |
| [`pulsar-engine`](https://github.com/Far-Beyond-Pulsar/Pulsar-Native/tree/main/.claude/commands) | Pulsar-Native's how-to skills, such as `/pulsar-engine:add-plugin` and `/pulsar-engine:add-component`. |
| [`helio`](https://github.com/Far-Beyond-Pulsar/Helio/tree/main/.agents/skills) | The `helio-architecture` skill, which every change to Helio or to Pulsar's rendering has to load. |

`pulsar-engine` and `helio` are read from the repositories that own them. Change a skill there; there is no copy here.
Both expect a Pulsar-Native checkout with its submodules, because they point to files in it.

## Install

**For your Claude account**, which covers your computer, cloud sessions and the threads of a project: open
[claude.ai/customize/plugins](https://claude.ai/customize/plugins), add the marketplace `Far-Beyond-Pulsar/.github`
and turn on the plugins you want. They load in sessions started after that.

**For one computer**, in a shell:

```
claude plugin marketplace add Far-Beyond-Pulsar/.github
claude plugin install pulsar-agent-guard@far-beyond-pulsar
claude plugin install pulsar-engine@far-beyond-pulsar
claude plugin install helio@far-beyond-pulsar
```

## Add a plugin

Add an entry to [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json). If the skill or tool already
lives in one of our repositories, point to its folder with a `git-subdir` source instead of copying it. Then run
`claude plugin validate .` and install it once from your checkout (`claude plugin marketplace add ./`).
A published name is permanent, because people's installs are recorded under it.
