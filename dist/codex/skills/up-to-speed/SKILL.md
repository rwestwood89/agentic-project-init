---
name: up-to-speed
description: Get Reid up to speed in short rounds in chat, so he can make a decision, meaning approve something, answer questions or decide next steps. Use it on your own, without being asked, whenever you need his decision on something he hasn't followed closely, such as a design or concept to approve, a set of questions, or work he is coming back to. Also when he says "get me up to speed", "catch me up" or "walk me through". Not for a direct question with a short answer, and not for a page he reads on his own later (use explainer).
---

Generated from `claude-pack/skills/up-to-speed/SKILL.md`. Rebuild this file instead of editing it by hand.


# Up to speed

I need you to get me up to speed, so I can confidently give you approval / answer questions / define next steps / otherwise provide my personal judgement. I must be well-informed about the context, and fully appreciate the situation and context. To do this, we will go multiple rounds where you explain things in chunks. Think CAREFULLY through your strategy here. Each round, I want you to limit yourself to ~200 words. End each round with what you plan to explain next. Start at the high-level to make sure I understand the big picture. Each subsequent round, help me understand the NEXT most important thing. If I stop at any point, you should have communicated the most important information. Use my questions as a guide as to what is important. If I ask a question, make the next round on that topic -- answering my question but in the context of what you think I need to understand.

## Finishing

End with what you need to decide, as clearly marked questions.

In a headless run, where you aren't in the conversation, the agent can't brief you in rounds. It puts the first round and the questions at the top of the document it's working on, if there is one, and in its final report.
