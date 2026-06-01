# Open Agent Workflow

Open Agent Workflow is a bridge-protocol-driven, multi-agent development workflow. It provides a Codex-oriented developer adapter, a Claude review adapter, and an optional Gemini/smux scout adapter, while keeping team- or user-specific behavior in overlays.

## Why

- Keep implementation and review separate.
- Make review gates reproducible through archived artifacts.
- Let teams customize persona, memory, risk gates, and local tooling without forking the core workflow.

## Quick Start

```bash
git clone https://github.com/bigbigmonkey123/open-agent-workflow
cd open-agent-workflow
./scripts/install.sh --dry-run
./scripts/check-env.sh
CLAUDE_BRIDGE_DRY_RUN=1 bridges/claude/claude-official-bridge send templates/review-request.md
CLAUDE_BRIDGE_DRY_RUN=1 bridges/claude/claude-official-bridge wait dryrun-0001 5
```

Expected dry-run output includes a deterministic task id and a sample verdict.

## Roles

| Role | Default Adapter | Purpose |
|---|---|---|
| Developer | Codex adapter | Implement, patch, and run local QA. |
| Reviewer | Claude adapter | Pre-dev and post-dev review gates. |
| Scout | Gemini adapter | Broad context, UI scouting, or alternate reasoning. |
| Human | Manual FTW gate | Production, destructive, expensive, or irreversible decisions. |

Codex is an adapter, not a hard dependency. Any CLI can implement the bridge protocol for the Developer role.

## Repository Layout

- `bridges/` — adapter scripts for Claude, Codex, Gemini, and tmux dependency docs.
- `docs/` — workflow, bridge protocol, customization, and release docs.
- `templates/` — AGENTS/CLAUDE/review/QA templates and persona examples.
- `examples/minimal-project/` — no-runtime demo project.
- `scripts/` — install, env check, render, secret scan, docs lint.
- `tests/` — dry-run and static tests.

## Private Overlays

Public core runs without overlays. Users may attach private overlays through `.agent-workflow/config.toml`, `AGENT_WORKFLOW_OVERLAY_DIR`, or CLI flags. Private overlays should stay outside public Git history.
