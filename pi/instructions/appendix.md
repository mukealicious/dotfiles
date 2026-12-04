## Pi Appendix

- Keep paid-search calls bounded: start with 1–3 targeted searches and fetch only high-value sources.

### Delegation

- Work directly unless the user asks for delegation. Then orchestrate with Rex (load the `rex` skill): choose the session, tab, and split layout that fits the work, and run each child as a headless agent (`pi -p`, `claude -p`, `codex exec`) in its own kept-open terminal.
- Give each concurrent writer its own `git worktree`.
- Name a result file in each child's task. `rex wait` on the child's block returns its exit status; then read the file, integrate, and validate.
