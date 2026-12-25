# rich-artifact

An [Antigravity](https://antigravity.google) plugin that makes designed, interactive HTML pages ("artifacts"), in the style of Claude artifacts.

You give a subject. The agent researches it, writes a design brief from the subject, and makes **one self-contained HTML file** with:

- a color theme, a display font and a text font that come from the subject
- one main picture or figure, drawn in SVG, with labels that do not touch
- controls that work, and a Play button for processes that occur over time
- a layout that works at 400px wide and on a wide screen, in light and dark mode

The skill makes no `.md` file. It does not deploy the page and it makes no public URL.

## Install

```bash
agy plugin install https://github.com/darsh-matariya/rich-artifact
```

**Manual install (no CLI):**

```bash
git clone https://github.com/darsh-matariya/rich-artifact ~/.gemini/config/plugins/rich-artifact
```

The plugin then shows in Antigravity (**Plugins > Installed**).

> This skill is also in [agy-toolkit](https://github.com/darsh-matariya/agy-toolkit), together with agy-in-chrome. Install only one of the two plugins. If you install the two plugins, the agent sees the rich-artifact skill two times.

## Use

Ask in chat, or use the slash command:

```text
Make an artifact: <your subject>
/rich-artifact <your subject>
```

Examples:

```text
Make an artifact: a 7-day Japan itinerary for Tokyo, Hakone, Kyoto, Nara and Osaka.
Make an artifact: how an espresso shot works, from grind size to extraction time to taste.
Make an artifact: how a jet engine makes thrust, from the intake to the exhaust.
```

The agent replies with the `file://` path of the HTML page. Open it in a browser.

## Update

```bash
cd ~/.gemini/config/plugins/rich-artifact && git pull
```

## What is in the plugin

```text
skills/rich-artifact/
├── SKILL.md                 the workflow: classify, research, write the design brief, build, check, reply
├── references/
│   ├── design.md            design rules: the brief, the picture, figures, color, type, layout, interaction
│   └── page-types.md        what each page type must show: explainer, repo overview, plan, report, comparison
└── assets/
    └── base.html            the skeleton: theme variables, copy buttons, and the figure helpers draw(), fixLabels(), play()
```

## Requirements

- Google Antigravity (or a different agent that reads `SKILL.md` skills)
- A browser to open the page

## Uninstall

```bash
agy plugin uninstall rich-artifact
```

## License

MIT. See [LICENSE](LICENSE).
