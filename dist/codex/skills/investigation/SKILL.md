---
name: investigation
description: Work through an open problem whose answer is not known yet, guided by a strategy the owner confirms, in a way the owner can follow and learn from. Use when asked to investigate, experiment, characterize something, find out whether an approach can work, or take on an open-ended or multi-day modeling task.
---

Generated from `claude-pack/skills/investigation/SKILL.md`. Rebuild this file instead of editing it by hand.


# Investigation

The output is for the owner and the engineers who build on the work. A good investigation leaves them understanding the problem: what was tried, why in that order, what happened, and how they know.

## Strategy

A strategy is like a plan, but it leaves room for discovery. It has three parts:

- **Goal:** what the work is for, with every specific success criterion that exists.
- **Constraints:** known rules, and any fixed steps of a plan.
- **Approach:** how the work will evolve as results come in, thought through in advance so the work keeps track of what it is trying to do.

Write the strategy from everything the owner has given (concept, plan, conversation) and confirm it with the owner in chat before starting.

## Log

Keep a live log as you go, so that everything could be reconstructed. Write it as you go, not after the fact.

## How to work

- Be ambitious. Keep trying, keep pushing, and see how far you can get.
- Be the orchestrator. Keep your own context lean, and have Opus-tier subagents do the work.

## What good looks like

- The goal is broken into questions, and each question is answered with evidence.
- The simplest approach that could work is tried first. A more complex one follows only when the evidence shows the simpler one falls short.
- Each result decides the next step, within the strategy.
- When a result means the strategy itself should change, the owner hears it and re-confirms the strategy.
- Important findings are verified.
- Results show the evidence: what was tried, how, what came out, and what it means.
- Results are presented the way the owner already likes to see them.

Done when the owner can follow the chain from the strategy to the answer and check each link.
