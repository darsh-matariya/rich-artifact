# rich-artifact

A skill for Google Antigravity that makes designed, interactive HTML pages ("artifacts"), in the style of Claude artifacts.

You give a subject. The agent researches it, writes a design brief from the subject, and makes **one self-contained HTML file** with:

- a color theme, a display font and a text font that come from the subject
- one main picture or figure, drawn in SVG, with labels that do not touch
- controls that work, and a Play button for processes that happen over time
- a layout that works at 400px wide and on a wide screen, in light and dark mode

The skill makes no `.md` file, does not deploy, and makes no public URL.

## Install

### Option 1: one command

```bash
curl -fsSL https://raw.githubusercontent.com/darsh-matariya/rich-artifact/main/install.sh | bash
```

### Option 2: clone the repo

```bash
git clone https://github.com/darsh-matariya/rich-artifact.git
cd rich-artifact
./install.sh
```

The installer copies the skill to the global skills folder of Antigravity:

```
~/.gemini/config/skills/rich-artifact/
```

If an old copy is there, the installer moves it to `~/.gemini/config/rich-artifact-backup-<date>` first.

### Also install for Claude Code

```bash
./install.sh --claude
```

This also copies the skill to `~/.claude/skills/rich-artifact/`. With curl, use `curl -fsSL <url> | bash -s -- --claude`.

### Manual install

Copy the `rich-artifact/` folder of this repo to `~/.gemini/config/skills/`.

## Use

Start a new Antigravity session, then type:

```
Use the rich-artifact skill. Make an artifact: <your subject>
```

Examples:

```
Use the rich-artifact skill. Make an artifact: a 7-day Japan itinerary covering Tokyo, Hakone, Kyoto, Nara and Osaka.
Use the rich-artifact skill. Make an artifact: how an espresso shot works, from grind size to extraction time to taste.
Use the rich-artifact skill. Make an artifact: how a jet engine makes thrust, from the intake to the exhaust.
```

The agent replies with the `file://` path of the HTML page. Open it in a browser.

## Update

```bash
cd rich-artifact
git pull
./install.sh
```

Or run the curl command again.

## Uninstall

```bash
./install.sh --uninstall
```

This removes the skill from the Antigravity and Claude Code skills folders.

## What is in the skill

| File | Content |
|---|---|
| `rich-artifact/SKILL.md` | The workflow: classify, research, write the design brief, build, check, reply. Also the quality checklist. |
| `rich-artifact/references/design.md` | Design rules: the brief method, the picture, figures, color, type, layout, interaction, common breakages, and what to leave out. |
| `rich-artifact/references/page-types.md` | What each page type must show: explainer, repo overview, plan, report, comparison, walkthrough. |
| `rich-artifact/assets/base.html` | The technical skeleton: theme variables, resets, phone tables, copy buttons, and the figure helpers `draw()`, `fixLabels()` and `play()`. |

## Requirements

- Google Antigravity (or another agent that reads `SKILL.md` skills)
- `bash`, `curl` and `tar` for the installer (macOS and Linux)

## License

MIT. See [LICENSE](LICENSE).
