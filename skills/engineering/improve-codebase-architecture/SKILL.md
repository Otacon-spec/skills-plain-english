---
name: improve-codebase-architecture
description: Spring cleaning for messy or tangled codebases (plain-English fork of mattpocock/skills). Scans for clutter, duplicates, and confusing files, shows a visual Before/After HTML report, and cleans up one safe step at a time.
disable-model-invocation: true
---

# Improve Codebase (Safe Spring Cleaning)

*Adapted in plain English from [mattpocock/skills (`improve-codebase-architecture`)](https://github.com/mattpocock/skills/tree/main/skills/engineering/improve-codebase-architecture).*

During long AI coding sessions, projects naturally accumulate clutter: giant files, duplicated logic, leftover experiments, and tangled dependencies that make the AI slower and more likely to break things. Run this skill every few sessions to tidy up safely.

**Golden rules:**
- **Speak plain English:** never intimidate the user with heavy architecture jargon (*"shallow modules"*, *"seams"*, *"ADRs"*). Explain every issue in simple terms: what's messy, why it slows things down, and how cleaning it helps.
- **Safety net first:** before making any cleanup edits, make sure a clean Git checkpoint (or backup commit) exists so the user can undo in 1 click.
- **No surprise rewrites:** show the visual report first and let the user pick what to clean up.

## Step 1: Focus on what actually matters

Don't waste time reorganizing files nobody touches.
1. If the user pointed to a specific folder or pain point, start there.
2. Otherwise, check recent history (`git log --oneline -n 30`) to spot the **hot-spot files** that keep getting edited over and over.
3. Scan the project (using a fresh read-only pass if helpful) and look for real clutter:
   - **Giant "do-everything" files** that are too long for the AI to read cleanly without making mistakes.
   - **Copy-pasted / duplicate logic** where the same thing is written in 2–3 places (so fixing a bug in one place leaves it broken in another).
   - **Dead / leftover code** from abandoned experiments that still confuses the AI.
   - **Tangled chains** where changing one small feature forces edits across 5–6 tiny files.
   - **Fragile untested parts** that keep breaking whenever you add something new.

## Step 2: Show a visual Before / After HTML report

Create a clean, self-contained HTML report in the OS temp folder (`$TMPDIR` or `/tmp` on Linux/macOS, `%TEMP%` on Windows) named `codebase-cleanup-<timestamp>.html` so nothing extra pollutes the project folder. Open it for the user and share the file path.

For each cleanup idea (keep it to the **top 3–5 highest-impact items**, not a scary list of 30):
- **Where it is:** exact file names.
- **What's messy (plain English):** why this causes bugs or slows the AI down.
- **How we'll tidy it up:** simple 2-sentence plan.
- **Before / After visual:** simple side-by-side diagram showing messy tangled boxes turning into clean, clear boxes.
- **Impact badge:** `High impact` / `Good cleanup` / `Optional`.

End the report with **Top recommendation**: the single easiest, highest-value cleanup to do first.

Then ask the user **one simple question**:
> *"I opened the visual cleanup report. Which item would you like to tackle first? (Or reply 'top' to start with #1.)"*

## Step 3: Clean one thing at a time & verify

Once the user picks an item:
1. **Create a safety checkpoint** (`git status` + commit/branch if needed) before editing.
2. **Walk through any quick decision** 1 question at a time if something is ambiguous.
3. **Apply only that cleanup** — don't mix in new features while cleaning!
4. **Verify nothing broke:** run the app/game or tests and prove everything still works as before.
5. **Update project docs** (`STATE.md` / `DESIGN.md` if present) and save a clean Git checkpoint.
