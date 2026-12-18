---
name: implement
description: "Implement a piece of work based on a spec or set of tickets."
disable-model-invocation: true
---

> **Plain-English mode (beginner-friendly fork):** Explain every step, question, and result in simple, everyday English. Avoid intimidating senior-engineer jargon — if a technical word is helpful, explain what it means in one short sentence first.

Implement the work described by the user in the spec or tickets.

If the user passes a ticket reference, fetch it (and its spec, if any) from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

Call the Skill tool with "tdd" where possible, at pre-agreed seams.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Once done, commit your work to the current branch.

Then call the Skill tool with "code-review" to review all commits made in this session. Commit any fixes on top.
