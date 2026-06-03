#!/usr/bin/env bash
set -euo pipefail

plugin_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
open_script="$plugin_dir/scripts/open-last-url"
printf -v open_command '%q' "$open_script"

tmux bind-key u run-shell "$open_command"
