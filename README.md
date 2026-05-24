# `/status` — Claude Code session TLDR skill

A terse, action-oriented snapshot of your current Claude Code session. Built for the moment you context-switch back and need to know in 15 seconds: did anything ship, what's left, what's next.

If everything from the conversation is genuinely finished, it outputs exactly:

```
Nothing pending. Ready for new task.
```

…and stops. No padding. No "here's a summary of what we did today" filler. Just the signal.

---

## Why this skill exists

Most "what just happened" outputs from AI assistants are too long, too prose-heavy, or too cheerful. By the time you've read the recap, you've lost the focus you were trying to recover.

`/status` enforces five fixed sections and a hard line budget:

```
## TL;DR

### Shipped
- <one-liner per shipped item with commit hash if applicable>

### Committed (this session)
| Hash | Subject |
|---|---|
| `abc1234` | feat(scope): one-line subject |

### Pending (your action)
1. <one specific action the user needs to take>

### Pending (my action)
1. <one specific action I should take next>

### Next step
<exactly one sentence saying what should happen next>
```

Empty sections are omitted, not filled with "N/A". Capped at ~25 lines for a normal session.

---

## Install

Pick one of these. The skill is a single `SKILL.md` file — no build step, no dependencies.

### Option A — Global (recommended, works in every project)

Clone into your user-level Claude Code skills directory.

**macOS / Linux:**
```bash
git clone https://github.com/rico2035/claude-skill-status.git ~/.claude/skills/status
```

**Windows (PowerShell):**
```powershell
git clone https://github.com/rico2035/claude-skill-status.git "$env:USERPROFILE\.claude\skills\status"
```

**Windows (Git Bash):**
```bash
git clone https://github.com/rico2035/claude-skill-status.git "$USERPROFILE/.claude/skills/status"
```

Restart your Claude Code session (or open a new one). The skill auto-loads.

### Option B — Project-scoped (one project only)

From inside the project directory:

```bash
git clone https://github.com/rico2035/claude-skill-status.git .claude/skills/status
```

### Option C — Manual

Download [SKILL.md](SKILL.md) and place it at one of:
- Global: `~/.claude/skills/status/SKILL.md`
- Project: `.claude/skills/status/SKILL.md`

---

## Use

Trigger with any of:

| Phrase | Triggers `/status`? |
|---|---|
| `/status` | ✅ |
| "give me an update" | ✅ |
| "what's the status" | ✅ |
| "where are we" | ✅ |
| "TLDR what just happened" | ✅ |
| "what did we ship" | ✅ |
| "what's left" | ✅ |
| "TL;DR" | ✅ |

The skill is read-only. It writes no files, asks no follow-up questions, and never modifies your todo list. It just reads signals (TodoWrite state, git log, working-copy diff, open questions in the conversation) and outputs the snapshot.

---

## Example output

After a session where two commits shipped and one item is waiting on the user:

```
## TL;DR

### Shipped
- R046 Customer Intelligence Brief scaffold (skill + template + intake)
- 7 community skills installed globally, malware-scanned clean

### Committed (this session)
| Hash | Subject |
|---|---|
| `10123a3` | feat(prime): customer intelligence brief scaffold (R046, REQ-123) |
| `82bbe73` | chore(prime): close R046 — mark released, move folder |

### Pending (your action)
1. Commit the REQ-129 entry in REQUEST-LOG.json (parallel session left it uncommitted)

### Next step
You commit the REQUEST-LOG.json housekeeping, then we start a new task.
```

After a session where everything is genuinely done:

```
Nothing pending. Ready for new task.
```

---

## How `/status` differs from neighboring skills

| Skill | Purpose |
|---|---|
| `/status` | Terse 15-second TLDR. Read-only. No file writes. |
| `/recap` | Long-form structured prose recap. Better when you need detail, not speed. |
| `/checkpoint` | Persists state to disk so you can resume across sessions. |
| `/roadmap` | Project-level status from planning docs, not session-level. |

Use the right one for the moment. `/status` is for "I have 15 seconds before my next call."

---

## Compatibility

Tested with Claude Code (CLI, VS Code extension, desktop app). The `SKILL.md` format follows the [Agent Skills specification](https://agentskills.io/specification) so it should also work with:

- OpenAI Codex CLI
- Cursor
- Windsurf
- Gemini CLI
- Any agent that supports the Agent Skills spec

The git-log and TodoWrite signals work best in agents that have shell access and a structured todo system. Other agents will gracefully degrade to "what was done / what's pending" from conversation context alone.

---

## License

[MIT](LICENSE) — Copyright © 2026 Ric S Kolluri ([Novatar.ai](https://novatar.ai))

You can use, modify, and redistribute this skill freely. Attribution appreciated but not required.

---

## Contributing

Issues and pull requests welcome at [github.com/rico2035/claude-skill-status](https://github.com/rico2035/claude-skill-status).

If you fork it and add useful triggers or sections, open a PR — the goal is to keep it terse, action-oriented, and useful for context-switching engineers.
