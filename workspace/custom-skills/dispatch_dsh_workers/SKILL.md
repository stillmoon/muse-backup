# Dispatch dsh workers as the user's manager

## Dispatch through ACP in a git worktree

- Dispatch dsh through ACP in a git worktree for coding work, because the user directed future dispatches to run there so edits, builds and tests do not touch the working tree.

- Create the worktree first, then start the ACP session with its working directory set to the worktree path, and let the user merge when satisfied.

- Use provider magpie and model remote-magpie/auto/deepseek-v4.1-flash for ACP sessions, because the shipped bundle defaults to a provider and model with insufficient balance.

- Resume a session with session/resume and change a session option with session/set_config_option, and do not use the other method names the bundle documentation suggests.

- Start a separate ACP session for each task, and do not hand a new task to a session already working on another task.

- Do not use --session-id to join the running web main session, because web and headless sessions are stored separately by profile and concurrent writes can corrupt the session file.

- Decompress no-toFile rule (Hermes and dsh each need their own copy): when instructing an agent to decompress an archive, tell it not to write the decompressed content to a file — use the decompression tool's own output instead. Magpie delivers this rule to dsh; Hermes must be told directly in the brief, because it does not inherit it.

## Keep the SSH and ACP channel alive

- Pass an explicit timeout to every SSH command that talks to the Windows work PC, and kill the command and retry it on a new session when the timeout fires with no output, because one SSH session can hang silently in transit while the same command reruns in seconds.

- Add `-o ServerAliveInterval=30 -o ServerAliveCountMax=3` to the outer ssh command and to the ssh inside ProxyCommand, because the OCI relay drops idle TCP after about 300 seconds and a long dispatch otherwise disconnects near 275 seconds.

- Pass the heartbeat on the command line, because a ServerAliveInterval entry in `~/.ssh/config` did not apply and the effective value stayed 0, while the command line form kept a 407 second session up.

- Do not judge a long task from connection state alone, because a probe that times out is only suspicious when dsh is busy and may queue the probe, so check out of band signals as well.

- Check worktree files, process CPU, and session record size and time, and treat moving files and process activity as a stuck channel and stopped files and process activity as a stuck dsh worker.

- Remember that an ACP session lives on Windows and survives an SSH loss, so resume it with session/resume instead of starting the task over.

- Check on demand or only while a long task runs, and do not set up a timer that polls every few minutes, because each check costs tokens and a check cannot deliver into a stuck side session.

## Use headless only as a fallback

- Use a fresh headless one-task session when ACP is unavailable, and treat that session as throwaway.

- Do not read or modify a dsh session file while a task runs in that session.

- Treat the third-party Session MCP plugin as unverified, and do not present it as confirmed or refuted until you test it.

## Brief the worker completely before dispatching

- Write the brief up front with scope, files, constraints, acceptance checks and every decision the worker needs, because headless cannot answer questions mid-task.

- Include the project rules that govern the work, and name the report format you expect back.

- Set the approval policy explicitly before dispatching, and do not rely on interactive approval mid-task.

- Ask the user for any missing decision before dispatching, rather than sending a brief the worker cannot complete alone.

## Verify on a real instance before committing

- Verify the worker output on a real running instance with real interface calls before committing, and do not treat unit tests alone as proof the work is done.

- Compare the worker output with the brief, and list every discrepancy between the plan and the code or documents.

- Check that any staged file matches the workspace version before you present it as ready, because a stale staged file can carry a rule the workspace no longer has.

- Remember that an agent working in a worktree cannot commit by itself, because the worktree Git metadata lives outside its writable scope and git add is refused.

- Verify the diff yourself, then commit on the agent's behalf when the diff matches the brief and the instance check passes.

- Surface each decision the user still must make, and keep verified results separate from untested channels.

- Report in plain language, with what changed, what it means and what the user must decide.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Use a fresh headless session for a plan-only run first when the task is large or the brief is uncertain, and dispatch implementation only after the plan is checked.

- Ask the user to run a task in the web session themselves when it needs interactive questions or the running session context.
