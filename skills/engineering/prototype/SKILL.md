---
name: prototype
description: Build a quick, throwaway test to see if an idea feels fun or looks right before spending hours building the real thing (plain-English fork of mattpocock/skills).
---

# Quick Throwaway Prototype (Plain English)

*Adapted in plain English from [mattpocock/skills (`prototype`)](https://github.com/mattpocock/skills/tree/main/skills/engineering/prototype).*

**Plain-English rule:** Keep explanations simple and visual. A prototype is just a **fast, throwaway sketch** to answer one question before spending hours building the real feature.

## Step 1: Pick which question you are testing
- **"Does this mechanic / logic feel right?"** (see [LOGIC.md](LOGIC.md))
- **"What should this screen / look feel like?"** (see [UI.md](UI.md))

If it's not obvious, ask the user in 1 plain sentence.

## Step 2: Build it fast and throwaway
1. **Mark it clearly as a test** (e.g. `prototype-*`) so it never gets mixed up with the real project.
2. **Make it 1-click to open:** one simple command or a single local HTML file they can open in their browser right away.
3. **Skip polish and databases:** keep fake data in memory, skip pretty styling or complex error handling — the goal is to learn in 5 minutes, not 5 hours.
4. **Show what's happening:** display clear on-screen numbers or visual feedback whenever the user clicks or moves something.
5. **Keep the lesson, toss the mess:** once the user decides what they like, bring only the winning idea into the real project (and save or delete the throwaway file so it doesn't clutter the folder).
