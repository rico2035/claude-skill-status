# Security

## What this repo ships

This repository contains **no API keys, no tokens, no credentials, and no private endpoints**.

`/status` is a single markdown file (`status/SKILL.md`) that Claude Code reads to format a session-status response. It is pure prompt content — no code, no network calls, no background processes, no file writes.

The skill instructs Claude to:

1. Read the current TodoWrite state from the conversation
2. Run `git log` and `git status --short` to enumerate commits and uncommitted changes
3. Format the result as a short TLDR

That's it. Every action happens inside your existing Claude Code session under your own permissions.

## What this repo does NOT do

- **No telemetry.** Nothing is written, transmitted, or logged outside your session.
- **No network calls.** The skill only runs local `git` commands when Claude chooses to invoke them.
- **No background processes.** Read-only, foreground-only output.
- **No file writes by the skill itself.** `/status` is a read-only TLDR generator. (`/checkpoint` is a separate skill that does persist state — different tool.)
- **No analytics in the installers.** `install.sh` and `install.ps1` download files from GitHub and copy them to `~/.claude/skills/status/`. That's the entire operation.

## Reporting a security issue

For vulnerabilities, sensitive disclosures, or any concern you'd rather not file publicly, email:

```
ric@novatar.ai          (primary)
ricskolluri@gmail.com   (backup)
```

For non-sensitive issues (typos, broken links, doc bugs), open a public GitHub issue.

Please **do not** post potential vulnerabilities to public issues, social media, or pull-request comments before they have been triaged.

## Supply chain

The skill is plain markdown. There is no JavaScript runtime, no compiled code, and no third-party binary in this repository.

The installers (`install.sh`, `install.ps1`) use standard system tools (`curl`, `tar`, `Invoke-WebRequest`, `Expand-Archive`) only. Read them before piping to `bash` or `iex` if you want to verify — they're each under 100 lines.

## Scope of trust

When you install `/status`, you are trusting:

1. **The maintainer of this repo** (Ric S Kolluri / Novatar.ai) to ship clean files.
2. **GitHub** to serve the files you requested.
3. **Anthropic's Claude Code** to execute the skill correctly inside your session.

If any of those trust assumptions feel uncomfortable, you can read every file in this repo before installing. There are only two pages of content: `LICENSE`, `README.md`, `SECURITY.md`, `CHANGELOG.md`, `.gitignore`, `install.sh`, `install.ps1`, and `status/SKILL.md`.
