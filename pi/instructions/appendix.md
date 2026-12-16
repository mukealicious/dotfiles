## Pi Appendix

- Keep paid-search calls bounded: start with 1–3 targeted searches and fetch only high-value sources.

### Delegation

- Work directly unless the user asks for delegation. Then orchestrate with Rex: arrange children in tabs or split panes, and start each as an interactive agent with its task as the opening prompt (`pi "…"`, `claude "…"`, `codex "…"`).
- Give each concurrent writer its own `git worktree`.
- Name a result file in each child's task, written as its final act. The child is done when that file exists; check every few minutes and report progress from `rex capture`. Then read the file, integrate, and validate.
- Keep Rex tidy: the only open tabs should be ones the user needs to look at or work still running. At the end of each turn, close helpers that have finished, and reuse an open helper for follow-up work rather than opening a new one. Closing is safe; sessions can be reopened later.
