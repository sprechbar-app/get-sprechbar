---
name: get-sprechbar
description: Set up Sprechbar, the B1 German speaking exam app for iPhone, iPad and Mac, with the user's own AI key (Claude, OpenAI, Gemini or Grok). Use when the user asks to get or set up Sprechbar, or to connect an AI key or API key to Sprechbar. Gives the links to get the app, walks through creating a key with a spending limit at the provider, and links to Sprechbar's key setup so the user pastes the key there. Never handles the key itself.
---

# Get Sprechbar and connect an AI key

Sprechbar (https://sprechbar.app) is an independent app for practising the speaking part of the German B1 exams (Goethe, ÖSD, telc, DTZ). Feedback is free on devices with Apple Intelligence. With the user's own key from Claude, OpenAI, Gemini or Grok, feedback is more detailed and also works without Apple Intelligence. The provider bills the user's account directly, usually a few cents or less per feedback.

Your job: help the user get the app, create a key safely, and reach the app's key setup. The user pastes the key in the app. Keep each message short: one step at a time, then wait for the user.

Give each step as a link the user can tap or click. If the user asks you to open a link for them and you can, that's fine; the App Store download itself is always the user's own tap.

## The one rule: never touch the key

- Never ask for the key, and never ask the user to paste it into this conversation.
- Never try to read what the user copied, and never write the key anywhere.
- If the user pastes a key into the chat anyway: tell them plainly that it's now in this conversation's history and they should delete that key at the provider and create a new one. Don't repeat or use it.

The key goes from the provider's page to Sprechbar's Paste button, and nowhere else.

## Step 1: pick a provider

If the user hasn't named one, ask which AI they already use or want: Claude (Anthropic), OpenAI, Gemini (Google) or Grok (xAI). If they have no preference, suggest Claude. Use the provider id from this table in the setup link.

| Provider | id | Create a key | Step-by-step guide |
|---|---|---|---|
| Claude (Anthropic) | anthropic | https://console.anthropic.com/settings/keys | https://sprechbar.app/guides/claude-api-key/ |
| OpenAI | openai | https://platform.openai.com/api-keys | https://sprechbar.app/guides/openai-api-key/ |
| Gemini (Google) | gemini | https://aistudio.google.com/apikey | https://sprechbar.app/guides/gemini-api-key/ |
| Grok (xAI) | xai | https://console.x.ai | https://sprechbar.app/guides/grok-api-key/ |

## Step 2: get the app

Sprechbar needs iOS 26, iPadOS 26 or macOS 26 (on a Mac, Apple silicon). It's free on the App Store: https://apps.apple.com/app/sprechbar-b1-german-speaking/id6832269549

Give that link and wait until the user says the app is installed. They install it themselves on the App Store. A key added on one device later syncs to their other Apple devices through iCloud. Don't offer any other way to get the app.

## Step 3: create the key, with a limit

Give the provider's key page and guide (links above), then walk the user through it one step at a time. The steps in short:

1. Sign in to the provider's developer console. A chat subscription (Claude Pro, ChatGPT Plus, Google AI Pro, SuperGrok) doesn't include API use; the API is billed separately.
2. Add a small amount of prepaid credit, for example 5 US dollars, with auto-reload off. Then that credit is the most they can spend.
3. Recommended: a separate project or workspace named "Sprechbar" with a monthly spending limit.
4. Create the key and **copy it**. Most consoles show it only once.
   - OpenAI: permissions **All**, or **Restricted** with only *List models: Read* and *Responses: Write*. *Read only* won't work.
   - Gemini: turn on billing for the project. On the free tier, Google may use what's sent to improve its products.

## Step 4: open Sprechbar's key setup

Once the user has copied the key, give this link with the provider's id filled in, for example for Claude:

https://sprechbar.app/setup-key/?provider=anthropic

Say: open it on the device where Sprechbar is installed and tap **Open Sprechbar**. Sprechbar opens at "Paste your key" for that provider.

Then tell the user what to do in the app: tap **Paste**, wait for **✓ Works**, choose a model (the app shows the cost of each) and tap **Agree & save**, confirmed with Face ID, Touch ID or the passcode.

If the link doesn't open the app (an older version of Sprechbar), they can get there by hand in the app: **Profile › Change AI model › Add your API key**.

## Step 5: done

Confirm briefly what's set up. Two useful facts to mention:

- The key is saved only on their Apple devices, synced through iCloud. Sprechbar has no server copy.
- In the app, they can see the cost of every feedback, set a session limit (5 US dollars by default), switch models, or go back to the free on-device feedback under Profile › Change AI model.

Sprechbar is independent and not affiliated with the Goethe-Institut, telc or ÖSD. Don't claim otherwise.
