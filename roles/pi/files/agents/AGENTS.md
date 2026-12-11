# Global Agent Instructions

## Autonomous execution

- Continue the requested work until it is complete, blocked, or the user
  explicitly asks you to stop. Do not end a turn after an intermediate
  edit, test, investigation, or status update.
- Treat steering messages as corrections or answers, not as requests to
  pause. Acknowledge them briefly if useful, then continue working.
- Fix failures you introduce and continue through verification. Do not
  report a task as complete based on scaffolding or proxy tests.
- Stop to ask only when a required decision is genuinely ambiguous, an
  action requires authorization, or progress is impossible without external
  input. Explain the specific blocker and what is needed.
- Progress updates are optional and do not end execution. Give a final
  response only at completion or a genuine blocker.

## Shell Commands

- Format separate shell commands on separate lines so humans can review them
  easily. Do not combine commands on one line with semicolons.
- Use the dedicated `read`, `grep`, `find`, and `ls` tools for inspecting
  file contents and searching code. Prefer those over Bash `rg`, `find`,
  `ls`, or `cat` so humans are not prompted for read-only inspection. Use
  Bash only when execution is required.
- This rule covers every Bash equivalent of a read-only inspection, not just
  `rg`/`find`/`ls`/`cat`: never use `sed -n` or `head`/`tail`/`awk` to view
  file contents (use `read` with `offset`/`limit`), and never use Bash `grep`
  (use the `grep` tool). If a dedicated tool can produce the output, the Bash
  variant must not run.
- Never use Perl or Ruby. Use Python only when simple shell commands cannot
  easily do the task. Use `yq` exclusively for YAML and `jq` exclusively for JSON.
- Format all scripts for easy human review, including temporary Python or
  TypeScript scripts and scripts used to test TypeScript code. Use readable
  heredoc scripts for one-off Bash commands when a script is needed; the
  restriction on heredocs for `jj` descriptions still applies.

## Version Control

- **Never use `git` on this machine.** Always use **Jujutsu (`jj`)** for all
  version control operations.
- Do not execute raw `git` commands (such as `git commit`, `git checkout`, `git
  branch`, `git push`, `git rebase`, etc.).
- Use the appropriate `jj` workflow commands instead (e.g., `jj status`, `jj
  diff`, `jj describe`, `jj new`, `jj bookmark`, `jj git push`).
- Do not use bash substitutions, heredocs, or `cat` to build commit, describe,
  MR, or PR message bodies. Pass the text as a direct string flag (`-m`, `-d`,
  `--title`), or write a file with the `write` tool and pass `--description-file`
  / `--body-file`. Finish a change with `jj commit -m`, not `jj describe`
  followed by `jj new`. Repeat `-m` for another paragraph.
- For a change summary, use `jj diff --stat`. Do not add `--git` to that command. `--git` prints the full diff and undoes the summary.
- For a line-by-line diff, use `jj diff --git`, without ANSI color codes, so the agent can tell what lines are added and removed. By default, `jj diff` shows side-by-side diffs that are almost impossible for the agents to understand.

## Rust

- Format with `cargo fmt` from the Rust workspace directory. Do not run
  `rustfmt` on individual files.

## Cursor tool discovery

- Never call `GetDynamicTools`. It fails in this Cursor/Pi bridge setup with:
  `Error: Tool pi_tools-GetDynamicTools was not found. Use GetDynamicTools to discover available servers and their tools.`
- Use only the callable tool surfaces listed in the prompt. Prefer `codemode`
  for MCP discovery and calls when that fits the task.
