# Changelog

All notable changes to `/status` will be documented in this file.

The format is loosely based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [2.0.0] — 2026-05-25

Installer infrastructure release. Anyone can now install `/status` with a single command.

### Added
- `install.sh` for macOS / Linux / WSL with `-y` flag and local-checkout fallback.
- `install.ps1` for Windows PowerShell with `-Force` flag and local-checkout fallback.
- `SECURITY.md` documenting the no-secrets / no-telemetry / read-only trust model.
- `Contact` section in README with work + personal emails and GitHub handle.
- Companion-repo cross-link to [`/cscale`](https://github.com/rico2035/cscale-skill) in README.

### Changed — BREAKING
- **`SKILL.md` moved from repo root to `status/SKILL.md`.** Required so the installer can copy the `status/` directory into `~/.claude/skills/status/` as a single unit. If you previously installed by manually copying `SKILL.md` from the repo root, the file now lives one directory down. Re-running the new installer fixes this automatically.
- README rewritten around the install command, with the existing rationale framing preserved.

### Migration from v1.0.0

If you installed manually from v1.0.0 (copying root `SKILL.md` into `~/.claude/skills/status/SKILL.md`), nothing is required — your installed copy still works. The skill content is unchanged.

If you want to switch to the installer-managed flow:

```bash
curl -fsSL https://raw.githubusercontent.com/rico2035/claude-skill-status/main/install.sh | bash
# or on Windows:
# irm https://raw.githubusercontent.com/rico2035/claude-skill-status/main/install.ps1 | iex
```

The installer overwrites `~/.claude/skills/status/SKILL.md` with the v2.0.0 version (identical content).

### Security
- No API keys, tokens, credentials, or private endpoints ship with this repo.
- No telemetry. The skill is read-only and runs entirely inside your Claude Code session.
- See [SECURITY.md](SECURITY.md) for reporting and trust model.

---

## [1.0.0] — initial release

- First public version of the `/status` skill.
- Single-file `SKILL.md` at repo root.
- Manual install: copy `SKILL.md` into `~/.claude/skills/status/SKILL.md`.
