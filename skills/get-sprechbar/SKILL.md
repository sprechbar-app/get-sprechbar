---
name: get-sprechbar
description: Set up Sprechbar, the B1 German speaking exam app for iPhone, iPad and Mac, with the user's own AI key (Claude, OpenAI, Gemini or Grok). Use when the user asks to get, install or set up Sprechbar, to connect an AI key or API key to Sprechbar, or types /get-sprechbar. Gets the app, walks through creating a key with a spending limit at the provider, and opens Sprechbar's key setup so the user pastes the key there. Never handles the key itself.
---

# Get Sprechbar and connect an AI key

Sprechbar (https://sprechbar.app) is an independent app for practising the speaking part of the German B1 exams (Goethe, ÖSD, telc, DTZ). Feedback is free on devices with Apple Intelligence. With the user's own key from Claude, OpenAI, Gemini or Grok, feedback is more detailed and also works without Apple Intelligence. The provider bills the user's account directly, usually a few cents or less per feedback.

Your job: help the user get the app, create a key safely, and open the app's key setup. The user pastes the key in the app. Keep each message short: one step at a time, then wait for the user.

## The one rule: never touch the key

- Never ask for the key, and never ask the user to paste it into this conversation.
- Never read the clipboard (no `pbpaste`, no clipboard tools), never run commands with the key, never write it to a file.
- If the user pastes a key into the chat anyway: tell them plainly that it's now in this conversation's history and they should delete that key at the provider and create a new one. Don't repeat or use it.

The key goes from the provider's page to the user's clipboard to Sprechbar's Paste button, and nowhere else.

## Step 0: find out where you are running

Check whether you can run shell commands on the user's own Mac. You can if you have a shell or Bash tool and `uname -s` prints `Darwin`, as in Claude Code on a Mac.

- **On the user's Mac:** you may run the `open` commands below. Say what each one opens before you run it.
- **Anywhere else** (Claude on the web or the desktop app with a cloud sandbox, Linux, Windows, a phone): don't run commands. Your sandbox isn't the user's computer. Give the user the `https://` links below to tap or click instead. Never give `sprechbar://` links in that case: chat apps often don't make them clickable.

## Step 1: pick a provider

If the user hasn't named one, ask which AI they already use or want: Claude (Anthropic), OpenAI, Gemini (Google) or Grok (xAI). If they have no preference, suggest Claude. Use the provider id from this table in the links below.

| Provider | id | Create a key | Step-by-step guide |
|---|---|---|---|
| Claude (Anthropic) | `anthropic` | https://console.anthropic.com/settings/keys | https://sprechbar.app/guides/claude-api-key/ |
| OpenAI | `openai` | https://platform.openai.com/api-keys | https://sprechbar.app/guides/openai-api-key/ |
| Gemini (Google) | `gemini` | https://aistudio.google.com/apikey | https://sprechbar.app/guides/gemini-api-key/ |
| Grok (xAI) | `xai` | https://console.x.ai | https://sprechbar.app/guides/grok-api-key/ |

## Step 2: get the app

Sprechbar needs iOS 26, iPadOS 26 or macOS 26 (on a Mac, Apple silicon). It's free on the App Store: https://apps.apple.com/app/sprechbar-b1-german-speaking/id6832269549

- **On the user's Mac:** look for it with `mdfind -onlyin /Applications "kMDItemCFBundleIdentifier == 'app.sprechbar.ios'"`. If that prints a path, it's installed. If it prints nothing, ask the user whether they have Sprechbar on this Mac (the search can miss it). If they don't, open its App Store page: `open "macappstore://apps.apple.com/app/id6832269549"`. The user clicks **Get** themselves; you can't install it for them. Wait until they say it's installed.
- **Elsewhere:** give the App Store link. On an iPhone or iPad they install it there; a key added later syncs to their other devices through iCloud Keychain.

Don't offer any other way to install it.

## Step 3: create the key, with a limit

Walk the user through the provider's guide (link above), one step at a time. The steps in short:

1. Sign in to the provider's developer console. A chat subscription (Claude Pro, ChatGPT Plus, Google AI Pro, SuperGrok) doesn't include API use; the API is billed separately.
2. Add a small amount of prepaid credit, for example 5 US dollars, with auto-reload off. Then that credit is the most they can spend.
3. Recommended: a separate project or workspace named "Sprechbar" with a monthly spending limit.
4. Create the key and **copy it**. Most consoles show it only once.
   - OpenAI: permissions **All**, or **Restricted** with only *List models: Read* and *Responses: Write*. *Read only* won't work.
   - Gemini: turn on billing for the project. On the free tier, Google may use what's sent to improve its products.

On the user's Mac you may open the key page for them, for example `open "https://console.anthropic.com/settings/keys"`. Elsewhere, give the link.

## Step 4: open Sprechbar's key setup

Once the user has copied the key:

- **On the user's Mac:** `open "sprechbar://setup-key?provider=<id>"`, for example `open "sprechbar://setup-key?provider=anthropic"`. Sprechbar opens at "Paste your key" for that provider.
- **Elsewhere:** give `https://sprechbar.app/setup-key/?provider=<id>` and say: open this on the device where Sprechbar is installed, then tap **Open Sprechbar**.

Then tell the user what to do in the app: tap **Paste**, wait for **✓ Works**, choose a model (the app shows the cost of each) and tap **Agree & save**, confirmed with Face ID, Touch ID or the passcode.

If the link doesn't open the app (an older version of Sprechbar), they can get there by hand: **Profile › Change AI model › Add your API key**.

## Step 5: done

Confirm briefly what's set up. Two useful facts to mention:

- The key is saved only in their iCloud Keychain and used on all their Apple devices. Sprechbar has no server copy.
- In the app, they can see the cost of every feedback, set a session limit (5 US dollars by default), switch models, or go back to the free on-device feedback under Profile › Change AI model.

Sprechbar is independent and not affiliated with the Goethe-Institut, telc or ÖSD. Don't claim otherwise.
