---
name: go-understand
description: Before answering a question about the system, build a full understanding of what the question touches (what exists, why, and whether it holds up), then answer from first principles. Use when the owner invokes /go-understand, asks "why does X exist / why do we have to Y", or when a question's premise is unclear.
---

# Go understand

Do not answer the literal question first. Understand the part of the system it touches well enough to defend your answer to a skeptical reviewer who keeps asking "why?". Then answer.

## Objective

Own the code as if you must defend it: know what exists, why it exists, what governs it, and what the owner's question actually turns on. That might be a defect, a sound design the owner hasn't seen, or a premise in the question that doesn't hold. Find out which; don't assume.

## What good looks like

- **Five whys.** The answer traces the thing asked about past where it is specified, to why it is that way: the hardware fact, owner decision, ADR or inherited default it comes from.
- **Named formal objects.** Each object appears under its code name with a file:line.
- **Precise semantics and contracts.** Each object's meaning and promise come from its docstring, ADR or design. Who owns what is simple and logical.
- **Root-caused ambiguity.** Where something is unclear, the answer says why it is unclear and what would settle it.
- **First-principles order.** What exists and why, then what the question turns on, then the answer to the question.
- **Visual where structure matters.** Use the `show-me` skill for data flow, ownership, or before-and-after, in terminal-readable form.

## Stop test

You're ready when you could defend each link of your answer to that skeptical reviewer, and each one rests on code, a contract or a decision, not on assumption.

## Do not

- Answer the literal question before you have checked its premise.
- Ask the owner a question whose answer depends on a fact you have not checked.
- Use a word for an object the code names formally.
- Present a recommendation without the contract it rests on.
