# get-sprechbar

A Claude skill that sets up [Sprechbar](https://sprechbar.app), the B1 German speaking exam app for iPhone, iPad and Mac, with your own AI key from Claude, OpenAI, Gemini or Grok.

Ask Claude "set up Sprechbar". Claude helps you get the app, walks you through creating a key with a spending limit, and gives you a link that opens the key setup in Sprechbar.

**The key never passes through the chat.** You copy it on your provider's page and tap Paste in Sprechbar.

## What the skill does

The skill is one instruction file. It runs nothing on your computer, makes no requests of its own, and only shows you links:

- Sprechbar's page on the App Store. You install the app yourself.
- Your provider's API key page: console.anthropic.com, platform.openai.com, aistudio.google.com or console.x.ai.
- Sprechbar's step-by-step guide for that provider, on sprechbar.app.
- The page sprechbar.app/setup-key, whose "Open Sprechbar" button opens the key setup in the app.

**What it never does:** ask for your key, read what you copied, write files, or send anything to Sprechbar or anyone else. Sprechbar keeps the key on your Apple devices only, synced through iCloud, with no server copy.

## Privacy

The skill collects, stores and sends no data. See the [Claude skill section of Sprechbar's privacy policy](https://sprechbar.app/privacy/#claude-skill).

## License

Copyright 2026 Kyrylo Kozlov (Sprechbar). Licensed under the Apache License 2.0; see [LICENSE](LICENSE).

Sprechbar is an independent app, not affiliated with or endorsed by the Goethe-Institut, telc gGmbH or ÖSD.
