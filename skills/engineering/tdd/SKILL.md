---
name: tdd
description: Test-first building in plain English: write one tiny check that fails first, write just enough code to make it pass, and repeat one small step at a time (plain-English fork of mattpocock/skills).
---

# Test-First Building (Plain English TDD)

*Adapted in plain English from [mattpocock/skills (`tdd`)](https://github.com/mattpocock/skills/tree/main/skills/engineering/tdd).*

**Plain-English rule:** Explain tests as simple "safety checks" that prove a feature works and catch regressions later. Avoid heavy testing jargon.

## What makes a good safety check?
A good test checks **what the player or user experiences** (for example: *"when the player catches 5 stars, the game shows You Win"*), not how the internal code is wired. That way you can clean up the code later and the check still works.

## Before writing any tests
Agree on **what to check** with the user first in 2–4 plain bullet points (e.g. *"1. Boat moves left/right, 2. Catching 5 stars wins, 3. Missing 3 stars loses"*). Don't write dozens of tests nobody asked for.

## The 3 simple rules
1. **Red first (fail before fix):** write ONE tiny check and run it to prove it actually fails before you write the feature.
2. **Green next (minimal code):** write only enough code to make that one check pass.
3. **One small step at a time:** don't write 20 tests up front. Do one test → make it pass → repeat. Save big code cleanup for after everything is green.

## Common traps to avoid
- **Testing internal wiring** instead of real behavior (breaks every time you tidy up code).
- **Fake checks that can never fail** (always compare against a real expected answer, not a formula copied from the code).
- **Unrealistic fakes:** if you simulate an external tool or file, make sure the fake behaves like the real thing.
