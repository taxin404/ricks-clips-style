#!/usr/bin/env bash
# Link the Ricks Clips Style skill where OpenCode discovers skills.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

[ -f "$HERE/SKILL.md" ] || { echo "SKILL.md not found next to install.sh" >&2; exit 1; }

for dir in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
  mkdir -p "$dir"
  target="$dir/ricks-clips-style"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    echo "warning: $target exists and is not a symlink; skipped" >&2
  else
    ln -sfn "$HERE" "$target"
    echo "$target -> $HERE"
  fi
done

command -v ffmpeg  >/dev/null || echo "warning: ffmpeg not found (scripts/assemble.py needs ffmpeg + ffprobe)" >&2
command -v python3 >/dev/null || echo "warning: python3 not found" >&2

echo
echo "Done. In OpenCode, mention the skill:  @ricks-clips-style <your prompt>"
echo "Optional exact caption timing: pip install faster-whisper"
