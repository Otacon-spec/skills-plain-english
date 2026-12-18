---
name: handoff
description: Save a clean plain-English summary of this chat so you can open a fresh blank chat and keep going without losing progress (fork of mattpocock/skills).
argument-hint: "What do you want to work on in the next chat?"
disable-model-invocation: true
---

> **Plain-English mode (beginner-friendly fork):** Explain every step, question, and result in simple, everyday English. Avoid intimidating senior-engineer jargon — if a technical word is helpful, explain what it means in one short sentence first.

# Fresh Chat Handoff

*Adapted in plain English from [mattpocock/skills (`handoff`)](https://github.com/mattpocock/skills/tree/main/skills/productivity/handoff).*

Use this when a chat gets long, slow, or stuck in loops — so you can close it, open a **brand-new blank chat**, and have the AI pick up right where you left off with zero old confusion.

## What to do

1. Write a short, crystal-clear handoff file in the OS temp folder (`$TMPDIR` or `/tmp`; `%TEMP%` on Windows) — or update `STATE.md` if the project already uses one.
2. Start with the **date and time** and remind the next AI to double-check current files/Git status before acting.
3. Include only 4 short sections in plain English:
   - **What works right now:** verified progress so far.
   - **Where we stopped / what's broken:** exact error or blocker (no long history).
   - **Key files to read:** paths to `DESIGN.md`, `STATE.md`, or the 2–3 main files (don't copy-paste whole files).
   - **Exact next step:** the first concrete thing to do in the new chat (plus any skills to load).
4. **Never include secrets:** redact any API keys, tokens, or passwords (`<REDACTED>`).
5. Give the user a **1-line copy-paste prompt** they can paste into the new blank chat to resume immediately.
