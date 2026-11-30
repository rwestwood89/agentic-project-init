---
name: show-me
description: Help the user understand the current topic visually with concise diagrams, code-shape sketches, and focused HTML artifacts.
---

Generated from `claude-pack/skills/show-me/SKILL.md`. Rebuild this file instead of editing it by hand.


<!-- Vendored from humanlayer/skills (MIT), plugins/show-me/skills/show-me/SKILL.md @ 6ab9013a10c2.
     Local changes: the HTML-open command is platform-aware (WSL explorer.exe, Linux xdg-open, macOS open); diagrams render on the HTML page, never as Mermaid in the terminal. -->

Help the user understand the current topic of conversation visually. Skip the preamble and keep prose brief. Pick the smallest view that makes the key point clear.

- Show logic or an algorithm as pseudocode:

```text
on(save)
  if content is unchanged
    return cached result
  write new content
  return fresh result
```

- Show runtime control flow as a call tree:

```text
submitForm
  createSession
    persistPrompt
    launchAgent
  navigateToSession
```

- Show UI structure as a component tree, including state and module boundaries that matter:

```tsx
<SessionPage> (apps/example/src/routes/session.tsx)
  useSessionEvents()
  <SessionToolbar>
    <RunSkillButton> (packages/ui)
```

- Show file responsibility or a broad refactor as a shallow file tree:

```text
src/
├── commands/       # parses user actions
├── sessions/       # owns session state
└── transport/      # sends API requests
```

- Show component interaction, control flow, or data flow as a Mermaid diagram on an HTML page (see the HTML item below). Never put a Mermaid block in the chat: the terminal shows it as unrendered source.

```mermaid
sequenceDiagram
    participant User
    participant UI
    participant Daemon
    User->>UI: choose command
    UI->>Daemon: send expanded prompt
    Daemon-->>UI: stream result
```

- Use `diff` when the point is what changes and the surrounding shape already exists. Match the diff shape to the topic.

For a component change:

```diff
 <SessionPage>
   useSessionEvents()
   <SessionToolbar>
+    <RunSkillButton />
   <SessionTimeline>
+    <SkillResultCard />
```

For a file-layout change:

```diff
 src/
 ├── commands/
+│   └── show-me.ts       # expands the slash command
 ├── sessions/
-└── transport.ts
+└── transport/
+    ├── client.ts
+    └── stream.ts
```

For a call-tree or call-stack change:

```diff
 submitForm
   createSession
     persistPrompt
+    expandSkillMention
     launchAgent
-  navigateToSession
+  navigateToSession
+    subscribeToEvents
```

For a state or control-flow change:

```diff
 on(save)
-  write content
+  if content is unchanged
+    return cached result
+  write new content
+  invalidate cache
```

- Show the whole block when most of it is new, when omitted context would hide ownership or order, or when the user needs a copyable target shape:

```ts
function expandSkill(command: string): string {
  const skillName = command.slice(1)
  return `use the ${skillName} skill`
}
```

- For any diagram, a visual UI, layout, or state comparison, write one focused HTML file — a diagram, an infographic, or a short slide deck, whichever fits the point. Render Mermaid in the page from a pinned CDN build (`https://cdn.jsdelivr.net/npm/mermaid@10.9.1/dist/mermaid.min.js`). Match the product's colors, type, spacing, and components; use real labels and data; support light and dark mode, desktop and mobile. Put it in the session scratchpad, then open it in the user's browser. Under WSL (`/mnt/c/Windows/explorer.exe` exists) use `explorer.exe`, which returns exit 1 even on success; otherwise `xdg-open` on Linux, `open` on macOS:

```
Bash(explorer.exe "$(wslpath -w path/to/show-me-{description}.html)")
```

In the chat, give the page's Windows path (`wslpath -w`) in case it does not open, and keep the text beside it short.

### guidance

Place each visual next to the short text it supports. Keep only the calls, files, props, states, and boundaries needed to answer the user's current question or the options to resolve the current discussion point.

You may use one of these, you may use several, it is unlikely you will use all of them. Use your judgement and don't overwhelm the user.
