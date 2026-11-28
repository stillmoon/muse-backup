# dispatch_opencode_workers

Dispatch opencode as a worker through its HTTP/SSE Server API on the Windows PC, with a complete brief up front, when acting as Moon's manager for a coding task. OpenChamber on the same PC shows the same sessions, so Moon can watch and manage there.

## Server (verified 2026-11-27, opencode v2.4.2)

- OpenChamber bundles its own opencode server: `opencode.exe` on `127.0.0.1:28894` (NOT the default 4096). OpenChamber.exe itself listens on `127.0.0.1:57123`.
- API base is `/api` (v2). v1 paths (`/session`, `/global/health`, `/doc`) return the SPA HTML in v2.4.2, not JSON.
- Auth: HTTP Basic, username `opencode`, password in the PC's `%USERPROFILE%\.config\opencode\service.json` (OpenChamber auto-generates it). Read it at runtime via PowerShell (`Get-Content ... | ConvertFrom-Json`); NEVER write the password into any file, script, report, or memory, and never print it.
- Model is already configured on the PC (DeepSeek via Magpie). Do not reconfigure it.
- Reach the server from this VM over the existing SSH path (see `~/workspace/winpc-ssh.md`: explicit ProxyCommand, never `-J`, heartbeats on both ssh invocations). Run API calls ON the PC via a `.ps1` script (write it in `/tmp`, `scp` it to the PC home directory, run `powershell -File xxx.ps1` over SSH), so the password never crosses into this VM's tool calls.

## API (v2.4.2)

- `GET /api/session` — list sessions. Returns `{"data":[...],"cursor":{...}}`.
- `POST /api/session` — create a session. Body `{"title":"..."}`. The session ALWAYS lands in the server's current directory (home, `C:\Users\58368`); there is NO way via the API to root it in another directory in v2.4.2 (verified 2026-11-27: body `directory` field, `x-opencode-directory` header, and `?directory=` query param are all ignored — three test sessions all came back with `location.directory` = home and the same home `projectID`). So enforce the working directory in the TASK TEXT instead (see Workflow step 2/3).
- `POST /api/session/{id}/prompt` — send a task (v2). Body `{"text":"..."}`. There is NO `prompt_async` in v2 (404); this endpoint is the async one. Returns the message; results arrive via events/polling. Send the body with .NET HttpClient (`Add-Type -AssemblyName System.Net.Http`; `StringContent(body, [Text.Encoding]::UTF8, "application/json")` with a Basic auth header) — do NOT use `Invoke-RestMethod` with a string body for this call (see the encoding pitfall below).
- `GET /api/session/{id}` — fetch one session: `outcome` (`"succeeded"` etc.), idle timestamps, cost, tokens. This is the reliable completion check.
- `DELETE /api/session/{id}` — delete a session.
- `GET /api/event` — SSE, GLOBAL endpoint only (no per-session `/api/session/:id/event` in v2.4.2).

## Completion signal: SSE (proven 2026-11-27), polling as fallback

**Root cause of the pilot failure (now fixed):** the pilot subscribed to `GET /api/event` WITHOUT a `directory`. The server is multi-instance (one instance per directory); without `directory` the subscription attaches to a default/empty instance and only ever yields `server.connected` + heartbeat, never any session event. With `?directory=<the session's directory>` the full session event stream arrives in real time.

**Working subscription (verified end-to-end 2026-11-27, sessions ses_de41da630ffe1uP60xi74e6NLB and ses_de4118e89ffeiqSegxYQnjnvkm):**
- Endpoint: `GET /api/event?directory=C:\Users\58368` (the session's `location.directory`; use the `x-opencode-directory` header as an alternative). Basic auth, same as other calls. This is the per-instance stream; do NOT use the global `/api/global/event` (control-plane only).
- Listener: `curl.exe -s -N -u "opencode:<password>" "<url>"` piped through PowerShell `ForEach-Object` to prepend a timestamp and append each line to a file on the PC. Run it as a foreground process via a background exec (`muse.exec` with `background=true`, plus a `timeout` so it exits on its own) — this is the reliable launch; `start /b` and `Start-Process` are flaky for this (each failed at least once). A `.NET HttpClient` streaming read is NOT reliable here: `GetStreamAsync().Result` hung indefinitely (killed after minutes, never wrote a line).
- Completion event in v2.4.2 is **`session.execution.succeeded`** (`data.sessionID` = the session; `durable.seq` is a per-session sequence number). There is NO `session.idle` event in v2.4.2's stream — do not wait for it. Failure is presumably `session.execution.failed`. Other useful types: `session.execution.started`, `session.step.started/ended`, `session.tool.called/success`, `session.usage.updated`, `session.text.delta`.
- Timing: the event arrives within ~20 ms of the session's `idle` timestamp (verified: idle 15:35:59.407, event in file 15:35:59.424). Subscribe BEFORE sending the prompt when possible (safest); a subscription established after the prompt but before the task finishes DOES still receive `session.execution.succeeded` (verified: subscribed ~10 s after the prompt, ~8 s before completion, event arrived). If you subscribe after the task already finished, you miss it — the stream is live, no replay.
- Fallback: if SSE is unavailable, poll `GET /api/session/{id}` every 60 seconds until `outcome` is set (e.g. `"succeeded"`) or a 20-minute timeout. Polling is cheap and the delay is at most 60 seconds.

## SSH 中断/挂死兜底（verified 2026-11-27）

- **活在 PC 的 server 上跑，不在 SSH 里。** opencode agent 在 PC 的 server 进程里执行，SSH 只是控制通道。SSH 断了、挂死了，agent 照常干活，不丢工作。重连后查会话状态（`GET /api/session/{id}` 看 `outcome`）或重新订阅 SSE 就能知道做没做完。
- **监听器与 SSH 解耦。** SSE 监听器跑在 PC 上，把事件追加写到 PC 本地文件（不要经 SSH 把事件流实时传回本机）。这样 SSH 断了监听器也不死、事件不丢；重连后读 PC 上的事件文件即可。试点监听器消失就是因为它跑在 SSH 前台、随 SSH 会话结束而死。
- **短命令：timeout + 先核对再重发。** 建会话、发任务这类 API 调用都是短命令，一律加 `timeout 60`。超时或挂死就杀掉、重连，然后先核对状态再决定要不要重发：查 `GET /api/session` 看会话建了没、查 `GET /api/session/{id}` 看任务发出没。不要盲目重发（会建出重复会话或重复发任务）。
- **保活。** 两跳 SSH 都加 `-o ServerAliveInterval=30 -o ServerAliveCountMax=3`，死连接能尽快发现，不会无限挂住。详见 `~/workspace/winpc-ssh.md`（单 SSH 会话传输层静默挂死 846 秒的教训；短命令显式超时、杀掉重跑；ACP 长等待不等短超时、靠带外检查判断、断了重连 + session/resume）。
- **错过 SSE 窗口的兜底。** SSE 是直播流不回放；如果 SSH 断的期间任务已做完，重连后订阅收不到那条完成事件。这时用轮询 `GET /api/session/{id}` 拿 `outcome`（兜底，见上节）。

## PowerShell pitfalls (all hit in the pilot)

- `.ps1` files must be ASCII ONLY. Chinese comments break under Windows PowerShell 5.1 (it reads UTF-8 as ANSI, variables go empty). No Chinese anywhere in a `.ps1`.
- Do NOT use a PowerShell here-string (`@'...'@`) for the task text; parsing fails. Put the task text in a separate `.txt` file and read it, or build it as a plain string.
- Do NOT use `curl.exe -d` to send a JSON body; the server rejects it ("Expected a valid JSON body").
- **Chinese / non-ASCII text is corrupted by `Invoke-RestMethod` (verified 2026-11-27).** Windows PowerShell 5.1 encodes a string `-Body` as ANSI (GBK on Chinese Windows), so Chinese becomes invalid UTF-8 JSON: the server either rejects it ("Expected a valid JSON body") or receives `?` in place of every Chinese character (the pilot task's Chinese instructions all showed as `?` in OpenChamber; the task still worked only because its file names and examples were ASCII). Fix: read the task file with `Get-Content -Encoding UTF8 -Raw`, build the JSON with `[PSCustomObject]` + `ConvertTo-Json -Compress`, and send it with .NET HttpClient (`Add-Type -AssemblyName System.Net.Http` first; `StringContent(body, [Text.Encoding]::UTF8, "application/json")`). Passing a UTF-8 byte array to `Invoke-RestMethod -Body` does NOT work either (server: "Expected string at [text]"). `Invoke-RestMethod` is fine for ASCII-only calls (list/create session), but the prompt body must go through HttpClient.
- `ConvertTo-Json` on a hashtable wraps a string as `{"text":{"value":...}}`. Build the body with an explicit `[string]` cast and `[PSCustomObject]`, or pass a literal JSON string.
- Do NOT pass the Authorization header via `Start-Process` (yields 401). Use `curl -u "opencode:<password>"` or `Invoke-RestMethod -Headers @{ Authorization = "Basic $b" }` where `$b` is built at runtime from `service.json`.
- Short SSH commands get an explicit short timeout (`timeout 60`); kill and retry on a hang. See `~/workspace/winpc-ssh.md` for the silent-hang lesson.

## Workflow

1. Create a scratch or worktree directory for the task on the PC; never let opencode touch a directory outside the task scope (especially not a repo where dsh is currently working).
2. Create a session via the API (title describes the task). The session will land in home (`C:\Users\58368`) — the API cannot root it in another directory in v2.4.2 (verified: body `directory`, `x-opencode-directory` header, `?directory=` all ignored). Note its id and `location.directory`. Moon's requirement is that the WORK is scoped to the project directory, not home; enforce that in the task text (step 3), not by trying to move the session.
3. Send the task via `POST /api/session/{id}/prompt` with the FULL brief in `text`, including the working directory and "do not modify anything outside that directory".
4. Wait for completion by polling (60s) or SSE. Record the outcome, cost, and token counts from the session object.
5. Verify independently over SSH (never via opencode): list the changed files, read the key diffs, run the tests/build yourself, record pass/fail counts.
6. Report to Moon: session id, what changed, test results, cost, and whether anything needs his decision. Clean up scratch scripts in the PC home directory when done; leave the work directory itself unless told to remove it.
