---
name: diagnosing-bugs
description: Step-by-step bug-hunting guide in plain English (fork of mattpocock/skills). Reproduces the bug first, tests one cause at a time, proves the fix works, and cleans up debug clutter.
---

> **Plain-English mode (beginner-friendly fork):** Explain every step, question, and result in simple, everyday English. Avoid intimidating senior-engineer jargon — if a technical word is helpful, explain what it means in one short sentence first.

# Diagnosing Bugs (No Random Guessing)

*Adapted in plain English from [mattpocock/skills (`diagnosing-bugs`)](https://github.com/mattpocock/skills/tree/main/skills/engineering/diagnosing-bugs).*

When something breaks or lags, the worst mistake is randomly editing code and hoping it works. Follow these 5 simple steps instead.

## Safety rule
Before showing any logs or command output, replace any API keys, tokens, or passwords with `<REDACTED>`.

## Step 1: Reproduce it reliably first
Before guessing why it's broken, find a fast, repeatable way to trigger the exact bug (a short test command, a script, or exact click steps).
- If you can't reproduce the bug yet, **stop and tell the user** what you tried and ask for a screenshot, error message, or log. Do not guess blindly.

## Step 2: Shrink it down
Remove extra steps or unrelated parts until you have the **smallest case** that still shows the bug. Fewer moving parts = much faster fix.

## Step 3: List the top 3 likely causes
Write down **2–3 plain-English guesses** ranked from most likely to least likely, and state how you'll check each one:
- *"If X is the cause, checking Y will show Z."*
Share the short list with the user so they can tell you if they already ruled one out.

## Step 4: Test one idea at a time
Change or check **one variable at a time** (if you add temporary debug logs, tag them with `[DEBUG]` so they are easy to remove).
- For lag/FPS issues: measure the time/FPS *before* and *after* instead of guessing.

## Step 5: Fix, prove it's fixed, and clean up
1. Apply the targeted fix.
2. Re-run the exact reproduction from Step 1 and **prove the bug is gone** (and add a quick test if possible so it never comes back).
3. Delete all temporary `[DEBUG]` logs or scratch files.
4. Explain in 2 plain sentences **what caused the bug** and **how it was fixed**.
