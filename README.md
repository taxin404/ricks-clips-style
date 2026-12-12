# Ricks Clips Style

An agent skill that turns one prompt into a **2.5D history/legend short** (60–75 s, vertical):
simple round-head cartoon characters inside rich, cinematic 3D-looking worlds, fast camera moves,
a calm narrator and white 1–2 word captions.

The skill writes the story and the look, plans every shot with image + motion prompts, then
assembles the finished MP4 with captions using FFmpeg.

> The original `SKILL.md` mentions a `/ricks-clips-style` command. That is a Claude Code form.
> In **OpenCode** the skill is discovered from `SKILL.md` and invoked as `@ricks-clips-style`.

## Contents

```
SKILL.md              the skill (router: 7 steps from story to final.mp4)
style/style-lock.md   the look lock + character sheet template
blueprints/story-ideas.md  30 true stories that fit the format
examples/story.md     a worked script example
scripts/assemble.py   clips + voiceover + captions -> 1080x1920 MP4 (ffmpeg)
install.sh            link the skill where OpenCode finds it
```

## Requirements

- **ffmpeg + ffprobe** on `PATH`
- **Python 3**
- Optional: `faster-whisper` (`pip install faster-whisper`) for exact caption timing — without it,
  captions are spread over detected speech, which is fine but less precise.

```sh
ffmpeg -version | head -1
python3 --version
```

## Install (OpenCode)

Clone it somewhere stable, then link it:

```sh
git clone https://github.com/taxin404/ricks-clips-style.git ~/.local/share/ricks-clips-style
~/.local/share/ricks-clips-style/install.sh
```

`install.sh` symlinks the folder into `~/.agents/skills/ricks-clips-style` and
`~/.claude/skills/ricks-clips-style` (both are global skill sources OpenCode reads). OpenCode
advertises and loads it live; no restart needed. The skill id is the directory name:
`ricks-clips-style`.

Manual equivalent:

```sh
mkdir -p ~/.agents/skills ~/.claude/skills
ln -sfn ~/.local/share/ricks-clips-style ~/.agents/skills/ricks-clips-style
ln -sfn ~/.local/share/ricks-clips-style ~/.claude/skills/ricks-clips-style
```

Or register the parent directory in `opencode.json` instead of symlinking:

```jsonc
{ "$schema": "https://opencode.ai/config.json", "skills": ["~/.local/share"] }
```

## Use

In OpenCode, mention the skill:

```
@ricks-clips-style a 60 s history short about the Dragon Earthquake Detector of 132 AD
```

The skill produces, in order:

1. `story.md` — the script (150–200 words)
2. `style.md` — the style lock + character lines
3. `shots.json` — 30–45 shots, each with an image prompt, a motion prompt and a duration
4. `final.mp4` — assembled from your generated clips + voiceover

Generation of images and audio is done on your side with whatever tools you have; the skill plans
the shots and assembles the result locally with FFmpeg.

### Assemble manually

```sh
python3 scripts/assemble.py --clips clips/ --vo vo.mp3 --script story.md --shots shots.json --out final.mp4
```

Defaults match the format (white captions, max 2 words, 70% height). Options:
`--color F5D547 --words 3 --ypos 0.8 --music bed.mp3`. `clips/` holds `01.mp4`, `02.mp4`, … or
stills (`.png/.jpg`), which get a slow push-in. Check 3 stills before posting:
`ffmpeg -ss 5 -i final.mp4 -frames:v 1 check.jpg`.

## Attribution

The skill content in this repository is the `ricks-clips-style` pack as provided (a single
`ricks-clips-style.zip`), reproduced as-is at the request of the machine owner. No license file was
included with the source pack; rights remain with its author. The `README.md`, `install.sh` and
`.gitignore` were added for the OpenCode setup. Do not reproduce third-party assets you do not have
the rights to.
