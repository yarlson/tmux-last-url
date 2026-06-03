# AGENTS.md

## Scope

- Applies to this whole repository.
- Project: minimal tmux plugin that opens last URL-looking string from active pane scrollback.
- Keep README user-facing. Keep this file agent-facing.

## Repo Map

- `tmux-last-url.tmux`: tmux plugin entrypoint and key binding only.
- `scripts/last-url`: stdin URL extraction only.
- `scripts/open-last-url`: tmux capture, error messages, opener orchestration.
- `test/run`: shell and tmux integration tests.
- `PLAN.md`: original scope and non-goals.

## Commands

- Prefix shell verification commands with `rtk`.
- Syntax check: `rtk bash -n tmux-last-url.tmux scripts/open-last-url scripts/last-url test/run`
- Full test: `rtk ./test/run`
- tmux version: `rtk tmux -V`
- Binding check: `rtk tmux list-keys -T prefix u`

## Development Rules

- Keep Bash portable and boring: `set -euo pipefail`, quoted expansions, no Bash arrays unless useful.
- Keep URL parsing in `scripts/last-url`.
- Keep browser/opening logic out of `scripts/last-url`.
- Keep tmux binding file free of parser and opener logic.
- Do not hardcode absolute repo paths.
- Do not launch real browsers in tests.
- Do not add config surface unless requested.

## tmux Plugin Guardrails

- Default key stays `prefix + u` unless task asks otherwise.
- Target input is active pane scrollback, not paste buffers.
- Use `tmux display-message` for user-visible failures.
- Preserve TPM compatibility: plugin entrypoint must work when sourced from plugin directory.
- Quote plugin paths; tests use a symlink path with spaces.

## Validation

- Run `rtk ./test/run` after any shell, binding, parser, or README behavior change.
- Update README when install, key binding, runtime behavior, limitations, or troubleshooting changes.
- Add behavior tests for parser or opener changes; avoid implementation-only tests.
