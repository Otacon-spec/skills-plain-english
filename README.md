# Skills — Plain English Edition (Fork of `mattpocock/skills`)

> **Credit & Original Repo:** This is a beginner-friendly fork of **[Matt Pocock's `mattpocock/skills`](https://github.com/mattpocock/skills)** (MIT License). All original credit goes to Matt Pocock — if you are a senior software engineer who prefers full architecture terminology, use the **[original repo here](https://github.com/mattpocock/skills)**.

## Why this fork exists

Matt Pocock's skills are some of the best AI coding playbooks on GitHub, but many of them use heavy senior-engineer jargon (*"shallow modules"*, *"seams"*, *"ADRs"*, *"HITL harness"*).

This fork keeps the **exact same smart workflows**, rewritten in **plain, everyday English** so beginners and vibe coders can use them without feeling intimidated.

---

## ⭐ Most Recommended Skill: `improve-codebase-architecture` (Code Spring Cleaning)

During long AI coding sessions, projects naturally pile up messy code: duplicate helpers, giant files that confuse the AI, leftover experiments, and fragile pieces that break easily.

**Run `/improve-codebase-architecture` every few coding sessions** to give your project a safe "spring cleaning":
1. **Safety first:** saves a Git checkpoint before changing anything.
2. **Scans for real mess:** finds duplicate code, oversized files, dead code, and tangled spots (focusing on the files you actually touch most).
3. **Shows a visual HTML report:** creates a local Before / After page without scripts or external downloads so you can *see* what's messy and why — in plain English.
4. **Cleans one thing at a time:** you pick what to tidy up first, and the AI verifies your game/app still works after every step.

- Plain-English version: [`skills/engineering/improve-codebase-architecture/SKILL.md`](skills/engineering/improve-codebase-architecture/SKILL.md)
- Original by Matt Pocock: [`mattpocock/skills` → `improve-codebase-architecture`](https://github.com/mattpocock/skills/tree/main/skills/engineering/improve-codebase-architecture)

---

## Other Simplified Skills Highlighted in This Fork

| Skill | What it does in plain English | Original |
| --- | --- | --- |
| **`improve-codebase-architecture`** | Safe spring cleaning for messy AI-generated code with a visual Before/After report | [Original](https://github.com/mattpocock/skills/tree/main/skills/engineering/improve-codebase-architecture) |
| **`handoff`** | Writes a clean summary of your current chat so you can open a **fresh blank chat** without losing progress | [Original](https://github.com/mattpocock/skills/tree/main/skills/productivity/handoff) |
| **`diagnosing-bugs`** | Stops the AI from randomly guessing fixes: reproduces the bug first, tests 1 idea at a time, proves it's fixed | [Original](https://github.com/mattpocock/skills/tree/main/skills/engineering/diagnosing-bugs) |

All other skills from [`mattpocock/skills`](https://github.com/mattpocock/skills) are preserved in `skills/`.

---

## Security Note (Prompt Injection)

> [!WARNING]
> **Always read `SKILL.md` files before installing them.** Prompt injection is an attack where untrusted skills hide malicious instructions inside normal text. Some folders also include shell scripts, templates and tool settings. Review those too. Install only the individual skills you need.

## How to Install

Copy only the skill folders you want into your AI app's skills directory (for example `~/.codex/skills/` or `~/.claude/skills/`):

```bash
git clone https://github.com/Otacon-spec/skills-plain-english.git
```

## License

MIT (inherited from [`mattpocock/skills`](https://github.com/mattpocock/skills)).
