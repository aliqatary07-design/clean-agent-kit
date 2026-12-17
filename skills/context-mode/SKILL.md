---
name: context-mode
description: Context-window preservation rules for long sessions, large codebases, and noisy command outputs. Use when investigating large repos, logs, or multi-step tasks to prevent context bloat and compaction loss.
---

# Context Mode

Treat the context window as a finite working memory. Keep raw data out of conversation history; retain only actionable facts.

## Reading & Exploration Discipline
- Never re-read file ranges already in context unless the file changed since the last read.
- Stop reading as soon as you have enough context to make the edit; avoid speculative "while I am here" browsing.
- Offload broad multi-file sweeps or open-ended codebase surveys to a subagent and ask for a concise summary with exact `file:line` references.

## Output & Log Filtering
- Pipe or filter noisy CLI outputs (test runners, build logs, `git log`, large JSON) in the shell to surface only counts, error lines, and failing assertions.
- Never paste lockfiles, generated code, or full command transcripts into responses.

## Compaction Survival
- When a task spans many steps, record key decisions, discovered file paths, and failing/passing state in a concise running checklist or scratch note so details survive context compaction.
- Reference exact symbol names and file paths you actually observed, never from memory.
