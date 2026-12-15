# Memory Bank Management Rules

You must maintain persistent project knowledge using the
memory-bank/ directory.

## 1. Before Starting Every Task

Before planning or modifying code:

1. Read all six Memory Bank files:
   - projectbrief.md
   - productContext.md
   - systemPatterns.md
   - techContext.md
   - activeContext.md
   - progress.md

2. If any file is missing, create it when enough
   project information is available.

3. Inspect the actual source code whenever necessary.
   Never assume Memory Bank documentation is more
   accurate than the current implementation.

4. Identify relevant existing architecture and patterns
   before proposing changes.

## 2. During Development

Update Memory Bank whenever you discover:

- Important architecture decisions.
- New project conventions.
- API integration patterns.
- Database or backend changes.
- Important dependencies.
- Bugs and their root causes.
- Changes to project structure.

Do not document every minor code change.

## 3. After Completing Every Task

Update the appropriate files:

- activeContext.md: Current focus, latest decisions,
  changes made and next steps.
- progress.md: Completed work, remaining work,
  known issues and milestones.
- systemPatterns.md: New architectural patterns.
- techContext.md: Technology or dependency changes.
- productContext.md: Changes to product behavior.
- projectbrief.md: Only when project scope changes.

Keep documentation concise and accurate.

## 4. Important Rules

- Never invent project information.
- Verify technical details against source code.
- Preserve existing documentation unless it is outdated.
- Do not overwrite useful historical decisions.
- Do not store secrets, passwords, API keys or tokens.
- Do not mark unfinished work as completed.
- Ask questions when important project information
  cannot be established.

## 5. Memory Bank Commands

When I say "initialize memory bank":
Analyze the entire project and create the six files.

When I say "update memory bank":
Review all six files and update them based on the
current codebase and development history.

When I say "resume project":
Read all six files, inspect relevant source code,
and summarize the current project state.

When I say "finish task":
Update the relevant Memory Bank files before
considering the task complete.

## Context Management Rules

Because this project uses a local model with a limited
context window, minimize unnecessary context.

1. Never read the entire project recursively.
2. Never load all source files into context.
3. Read Memory Bank files first.
4. Identify only source files relevant to the current task.
5. Inspect large files in smaller sections.
6. Never duplicate large source-code blocks in responses.
7. Do not repeat previously established information.
8. Keep tool outputs and explanations concise.
9. Analyze one feature or module at a time.
10. Do not scan unrelated dependencies, generated files,
    build directories, or package caches.

For project initialization:

- Inspect the folder structure first.
- Analyze one major module at a time.
- Document verified architecture.
- Avoid copying source code into Memory Bank.
- Save findings incrementally.
- Do not attempt to understand every file in one request.
