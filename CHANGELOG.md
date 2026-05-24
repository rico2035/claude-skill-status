# Changelog

All notable changes to this skill are documented here.

## [1.0.0] — 2026-05-22

### Added
- Initial release of the `/status` skill.
- Terse, action-oriented session TLDR with five fixed sections: Shipped, Committed, Pending (your action), Pending (my action), Next step.
- Terminal-state behavior: outputs exactly `Nothing pending. Ready for new task.` when the conversation is genuinely finished.
- Sources signal from: active TodoWrite state, recent git commits, uncommitted working-copy changes, open user questions, implicit follow-ups.
- Hard rules: one line per item, no preamble, commit hashes verbatim in backticks, file paths as clickable markdown links, capped at ~25 lines for a normal session.
- Empty sections are omitted rather than filled with "N/A" placeholders.
- Anti-pattern guidance baked into the skill body to prevent prose-recap drift.
