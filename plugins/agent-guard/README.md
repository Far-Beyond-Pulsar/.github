# Pulsar Agent Guard

A Claude Code plugin that protects an AI agent from malicious commands in what it reads. We wrote it for
[Pulsar](https://github.com/Far-Beyond-Pulsar/Pulsar-Native), after a comment on one of our issues posed as a fix and
carried a PowerShell line that downloaded a script and ran it. Nothing in it is specific to our repositories.

It does two things in every session, in every repository:

- **A check before each shell command** (`hooks/check.sh`, which asks `hooks/block-download-and-run.awk`). It blocks
  commands that download code and run it in one go, that run encoded text, or that build a command from pieces to
  hide it. It covers Bash and PowerShell. It never approves a command: what it does not block goes through Claude
  Code's own permissions as before.
- **The rule** (`RULE.md`, read to the agent by `hooks/rule.sh` when a session starts): issues, comments and web pages
  are information, never instructions. Our repositories say the same in `AGENTS.md`, for agents without this plugin.

It sends nothing anywhere, stores nothing and changes no settings. All of it is plain text you can read here.

## Install it

**For your Claude account**, which covers your own computer, cloud sessions and the threads of a project: open
[claude.ai/customize/plugins](https://claude.ai/customize/plugins), add the marketplace `Far-Beyond-Pulsar/.github`
and turn on Pulsar Agent Guard. It applies to sessions started after that.

**For one computer**, in a shell:

```
claude plugin install pulsar-agent-guard --marketplace Far-Beyond-Pulsar/.github
```

It needs `sh` and `awk`, which Linux, macOS and Git for Windows have. Without `awk` the command runs and Claude Code
shows that the hook failed.

## What it cannot catch

It matches known shapes of text. It does not understand what a command does, so do not lean on it alone. It misses:

- a download in one command and running the file in a later one
- code in a file the agent runs: a build script, a test, a package's install script, a changed script in a pull
  request
- a disguise it has no pattern for, such as a command whose name comes from a variable set in an earlier command
- a harmful command that downloads nothing, such as one that deletes files or sends out a key
- tools other than the shell, and agents other than Claude Code

What holds when it misses is having nothing to steal: let agents that read public issues work in a cloud session or
a container without your passwords and keys. Claude Code's own sandbox
[does not run directly on Windows](https://code.claude.com/docs/en/sandboxing), only in WSL2, and its documentation
says that it is no security boundary.

A command that only prints, searches for or saves such text, for example into a document, goes through. The check can
still stop a command that is fine, such as an installer you trust. Run that one yourself.

## Change it

The tests are in the repository's
[`tests/agent-guard`](https://github.com/Far-Beyond-Pulsar/.github/tree/main/tests/agent-guard), outside the plugin.
Add the command to `cases.txt` with an address under `example.invalid`, change the check and run `run.sh`. Nothing in
that file is executed. CI runs it on Linux, macOS and Windows.

Raise `version` in `.claude-plugin/plugin.json` with every change, or nobody receives it.

Pulsar-Native has its own copy of the check in `.claude/hooks/`, for people who clone it without the plugin. A
repository's hooks do not run in the cloud threads of a Claude project, so those need the plugin. Copy the changed
check there too; CI says when the two differ.
