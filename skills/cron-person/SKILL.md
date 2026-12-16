---
name: cron-person
description: Use when operating cron-person to approve .cronrc files, inspect tasks, manage system cron entries, or configure shell hooks.
author: alexgorbatchev
metadata:
  created_on: 2026-10-14 17:33
  last_modified: 2026-12-16 05:38
  status: current
---

Use `AGENT=1 cron-person` for compact output. Read the exact `.cronrc` commands and environment and approve only the intended contents before installing or executing tasks.

Read [setup](references/setup.md) for global flags, state, `.cronrc` grammar and exit codes; [directories](references/directories.md) for approval and status; [tasks](references/tasks.md) for listing and execution; [crontab](references/crontab.md) for installation and removal; [hooks](references/hooks.md) for prompt integration.

## Workflow

1. Inspect `.cronrc`, then run `AGENT=1 cron-person dir check <path>`.
2. Run `AGENT=1 cron-person dir allow <path>` to approve the current bytes.
3. Run `AGENT=1 cron-person task list` and `cron-person crontab show` to inspect active jobs and generated entries.
4. Run `AGENT=1 cron-person crontab sync` when installation is intended.
5. `cron-person dir deny <path>` revokes approval immediately; `cron-person crontab uninstall` removes the managed block. Reapprove intentional file edits before syncing again.

Other commands: `cron-person help`, `cron-person skill` (prints the install command and skill URL), `cron-person skill install <dir>` (Git-installs the skill into `<dir>/cron-person`, refusing an existing one, and prints `installed: <path>`), and `cron-person completion` with `cron-person completion bash`, `cron-person completion fish`, `cron-person completion powershell` and `cron-person completion zsh`, each taking `--no-descriptions` (bool, default false).

## Contributing fixes

When you verify a bug in this tool or a mismatch between this skill and the tool, fix it in
<https://github.com/alexgorbatchev/cron-person-cli-rust> with a regression test that fails without the fix, and open a
pull request. Use a minimal sanitized reproduction; keep raw logs, transcripts, credentials, private
endpoints and caller data out of the pull request.
