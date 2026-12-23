# AGENTS.md

Personal dotfiles managed by a Python engine (`engine/`, Python + uv + ruff).

## Commands

- `make check` — lint + tests, run before finishing
- `uv run pytest tests/` · `uv run ruff check engine/ tests/`
- `uv run python -m engine.cli status --health` — inspect installed state

## Layout

- `engine/` — CLI and install engine
- `modules/<name>/` — `module.yaml` plus `install/{linux,macos}.sh`, optional `uninstall/`, `config/`, `symlonk.toml`, shell files
- `bin/` — user scripts; `state/` — generated, gitignored

## Conventions

- New module: add `modules/<name>/module.yaml` (`name`, `description`, `platforms`, `depends`) and per-OS install scripts.
- Express ordering with `depends` (`base`, `shell`) instead of hardcoding it in scripts.
- Install scripts must be idempotent and safe to re-run.
- Never edit `state/` by hand; regenerate them with the CLI.
