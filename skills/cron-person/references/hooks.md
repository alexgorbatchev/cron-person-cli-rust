---
created_on: 2026-10-14 17:33
last_modified: 2026-12-16 05:38
status: current
---

## Prompt integration

`cron-person hook <shell>` accepts shell `bash`, `zsh`, or `fish` and prints its integration script to stdout. With no shell, it prints group help. It embeds the actual executable and chosen store. Load the output in the selected shell when prompt integration is intended, for example `eval "$(cron-person hook bash)"` in Bash.

Hooks register once, preserve existing prompt callbacks and the previous exit status, and only print warnings; they export no variables.

`cron-person hook export [shell]` is the hidden checker used by hooks. Optional shell accepts `bash`, `zsh`, or `fish`; the check is the same for each. It discovers the nearest ancestor `.cronrc` from cwd. Stdout is empty. Unauthorized or modified files emit a warning on stderr, with compact WARN output in agent mode. Allowed files and directories with no ancestor file are silent. File/state access failures are returned errors.
