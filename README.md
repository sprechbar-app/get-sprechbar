# get-sprechbar

A Claude skill that sets up [Sprechbar](https://sprechbar.app), the B1 German speaking exam app for iPhone, iPad and Mac, with your own AI key (Claude, OpenAI, Gemini or Grok).

It gets the app, walks you through creating a key with a spending limit, and opens Sprechbar's key setup. **The key never passes through the chat:** you copy it at the provider and tap Paste in Sprechbar.

## Install

### Claude Code

As a plugin, from this folder's repository:

```
/plugin marketplace add sprechbar-app/get-sprechbar
/plugin install get-sprechbar@sprechbar
```

Then ask "set up Sprechbar" or run `/get-sprechbar:get-sprechbar`.

To call it as plain `/get-sprechbar`, copy `skills/get-sprechbar/` to `~/.claude/skills/get-sprechbar/` instead.

In Claude Code on a Mac, the skill can open the App Store, the provider's key page and Sprechbar's key setup for you.

### Claude on the web and the desktop app

1. Download [get-sprechbar.zip](https://sprechbar.app/downloads/get-sprechbar.zip) (the `skills/get-sprechbar/` folder, zipped).
2. In Claude, open **Settings › Capabilities**, and under **Skills** upload the zip.
3. Ask Claude: "set up Sprechbar".

There, Claude runs in a cloud sandbox, not on your computer, so it gives you links to tap instead of opening apps.

## What this skill runs, opens and sends

The skill is one instruction file (`skills/get-sprechbar/SKILL.md`). It has no code, no MCP server and no hooks, and it makes no network requests of its own.

**Commands**, only when Claude can run them on your own Mac (Claude Code), and each one announced first:

- `uname -s`: checks whether Claude is running on a Mac.
- `mdfind -onlyin /Applications "kMDItemCFBundleIdentifier == 'app.sprechbar.ios'"`: checks whether Sprechbar is installed.
- `open "macappstore://apps.apple.com/app/id6832269549"`: opens Sprechbar's App Store page. You click Get yourself.
- `open "<provider key page>"`: opens your AI provider's API key page in your browser (console.anthropic.com, platform.openai.com, aistudio.google.com or console.x.ai).
- `open "sprechbar://setup-key?provider=<id>"`: opens the key setup in Sprechbar.

In Claude on the web, desktop or mobile, it runs nothing: it gives you the same pages as links.

**What it never does:** ask for your API key, read your clipboard, run a command with your key, write files, or send anything to Sprechbar or anyone else. You copy the key at your provider and paste it in Sprechbar, which stores it in your iCloud Keychain. Links it shows: sprechbar.app, the App Store, and your chosen provider's console.

## Privacy

The skill collects, stores and sends no data. See the [Claude skill section of Sprechbar's privacy policy](https://sprechbar.app/privacy/#claude-skill).

## How the hand-off works

The app registers the `sprechbar://` URL scheme:

- `sprechbar://setup-key?provider=anthropic` opens "Paste your key" for that provider (`anthropic`, `openai`, `gemini`, `xai`; `claude`, `chatgpt`, `google` and `grok` work too).
- `sprechbar://setup-key` opens the setup at the provider choice.

Chat apps usually make only `https` links clickable, so on the web the skill links to `https://sprechbar.app/setup-key/?provider=…`, a page with an "Open Sprechbar" button.

## Files

- `skills/get-sprechbar/SKILL.md`: the skill, the same for every Claude app.
- `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`: Claude Code plugin and marketplace.

## License

Copyright 2026 Kyrylo Kozlov (Sprechbar). Licensed under the Apache License 2.0; see [LICENSE](LICENSE).

Sprechbar is an independent app, not affiliated with or endorsed by the Goethe-Institut, telc gGmbH or ÖSD.
