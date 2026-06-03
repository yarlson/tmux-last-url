# tmux-last-url

Open the last URL-looking string from the active pane scrollback with one tmux key binding.

`tmux-last-url` is intentionally small: it scans the active pane history, finds the final `http://`, `https://`, or `www.` URL-looking token, and opens it with the first available system opener.

## Requirements

- tmux
- Bash
- awk
- One URL opener: `open`, `xdg-open`, or `wslview`

## Installation

### TPM

Add the plugin to your tmux config before the TPM init line:

```tmux
set -g @plugin 'yarlson/tmux-last-url'
```

Reload tmux, then press `prefix + I` to install it with TPM.

### Manual

Clone the repository:

```sh
git clone https://github.com/yarlson/tmux-last-url ~/.tmux/plugins/tmux-last-url
```

Source the plugin entrypoint:

```tmux
run-shell "~/.tmux/plugins/tmux-last-url/tmux-last-url.tmux"
```

Reload tmux:

```sh
tmux source-file ~/.tmux.conf
```

## Usage

Press `prefix + u`.

If a URL is found, it opens in your default browser. If the match starts with `www.`, the opener receives it as `https://...`.

If no URL is found, tmux shows:

```text
tmux-last-url: no URL found in active pane
```

## Behavior

- Input: active pane scrollback from `tmux capture-pane -p -S -`.
- URL forms: `http://...`, `https://...`, `www....`.
- Result: the last matching URL-looking string only.
- Cleanup: trims common trailing punctuation: `. , ; : ! ? ) ] }`.
- Errors: shown with `tmux display-message` when running inside tmux, stderr otherwise.

## Troubleshooting

If `prefix + u` does nothing, confirm the binding exists:

```sh
tmux list-keys -T prefix u
```

If TPM did not install the plugin, confirm TPM is initialized at the bottom of your tmux config and press `prefix + I` again.

If a URL is found but not opened, confirm one supported opener exists:

```sh
command -v open || command -v xdg-open || command -v wslview
```

## Development

Run the test suite:

```sh
./test/run
```

The tests check shell syntax, executable bits, binding installation, URL extraction, tmux failure messages, and opener selection without launching a real browser.

## Limitations

- Active pane scrollback is the target input, not tmux paste buffers.
- No URL preview UI.
- No fuzzy picker.
- No browser selection.
- No custom key or regex settings.
