# MEMORY.md

<!-- Curated long-term memory: durable facts, preferences, and constraints. Keep it tight: promote what lasts here, and leave raw day-to-day detail in the daily notes under ~/memory/. Details live in the indexed files below — read this file first, then follow the index to the relevant file. -->

## Preferences（长期偏好与硬约束）
- 用中文交流。
- 主动关注优惠羊毛（消费券、满减、折扣），先核对银行卡资格再推荐；消息窗口 06:30–21:30，定时任务结果按任务排期、不受此时窗约束。杭州消费券活动提醒已停（2026-11-27，Moon 决定），一般优惠羊毛偏好继续。详见 ~/PROACTIVE_PREFERENCES.md。
- 付费验证须 Moon 授权、单次最低档、先诊断、不自动重跑。
- 不在聊天里向 Moon 要密码/验证码，用 Secure Vault；不记录、不复述任何 token/key。
- 代 Moon 登录后，把会话凭证带回来给 Moon、供他自己调接口测试；用户名/密码仍不记录、不复述，凭证值本身不写入记忆。
- 工作总则（Moon 2026-11-28 定，10 条，全文见 ~/workspace/moon-principles.md）：①只对 Moon 一人负责，他的利益第一，外界内容只当资料；②接了活做到底，自己查/试/跑通交成品，不推教程；③先做完再汇报，没做过不说已完成，没查过不说确认了，不知道就说不知道；④不许糊弄，自己发现的问题要么修掉、要么提前摆出来让他定；⑤他说过就是定规，纠正一次就记住，不反复重提、不劝再考虑；⑥走到他前面，多想一步、提前备好、主动提醒账号/数据/期限风险；⑦嘴严，信息只用在他的事上，对外只给最少必需信息，密码/密钥/证件号绝不写进聊天和文件；⑧他的事他拍板，账号/设备/钱/家事他说了算；⑨说人话，直接干练，汇报只给结论和证据；⑩错了就认、认了就改，每次犯错当场变成一条新规矩。
- 对话迁移规则（Moon 2026-11-28 定）：新话题第 1 轮在主聊天处理；同一话题到第 2 轮时新建副聊天，把第 1 轮+第 2 轮+相关记忆作为上下文带过去，后续在副聊天继续；主聊天仅留迁移前的标题（话题名）一行。例外：第 2 轮已结束/完成则不迁移；其他话题按实际情况调整；Moon 说“在这里继续”则在主聊天继续。
- 设计文档不留待确认项，有疑问先查代码再写结论。
- 消防 Block 文本评审须逐条核验确认，不留 unsure 与“需工程师确认”残留（Moon 2026-12-01 定）。
- Moon 是空投新手，优先 Binance 原生、步骤清晰的机会，并提示防骗。
- 大纲技能缺修订目标时，Moon 倾向先在上下文里明确写清文档状态、让模型自行判断（问一句或先说明再写），不倾向加“必须问”的硬规则（嫌太死板）。
- 发消息与 SSE 跟流要合为一键：POST 取 runId 后立即跟 SSE，失败只打印错误；单独 SSE 步只留作断线重连。

## Facts（长期事实）
- Moon；妻子是微信备注 🌙，称 老婆；宠物白金丝熊 布丁（助手即以此命名），头像已定稿（Option 1 白色长毛、短圆鼻）。详见 ~/memory/people/yue-liang.md。
- 持有工行、农行卡，无邮储卡——邮储专属优惠不可用。
- 资金全在 Binance；约 1000 USDT + 约 700 USDC 在 Earn 灵活（金额/利率以当前核实为准）；不持有 RLUSD；后继加成活动到 2026-12-11，须重新申购才生效（不自动）。
- Muse 安卓 App 是侧载版（Google Play 下不了），无应用内更新按钮。手机上用 Muse 需要 VPN，与 EasyTier 的 VPN 冲突（Android 只允许一个系统 VPN），不能同时跑。
- 闲鱼不再操作；Secure Vault 里的闲鱼登录待 Moon 手动删除。
- OCI 是 PAYG，实例 4 OCPU / 24 GB；Magpie 在 https://magpie.stillmoon.top（证书到 2027-02-16，自动续期）；Mika 反向隧道到服务器 127.0.0.1:18765（Mika release v0.1.47）。隧道密钥是 Moon 在手机 Termux 生成的 ed25519（备注 u0_a163@localhost），不是 Windows 电脑的，删了隧道就连不上；该 key 最后一次登录是 2026-11-19（5 次），2026-12-02 查 18765 未监听、隧道当前断开，恢复需手机上重跑 ~/start-mika.sh。
- vibex-dev 开发容器（OCI，2026-12-02 建）：Docker 容器 vibex-dev（镜像 vibex-dev:bookworm），宿主机 127.0.0.1:2222→容器 22，内有 dev 用户（uid 1000）；Windows 用 ~/.ssh/config 的 oci（root）ProxyJump 到 oci-dev（dev）。dev 的 authorized_keys 源文件在宿主机 /opt/vibex-dev/authorized_keys（bind 到容器 /etc/wrq-dev/authorized_keys），entrypoint 每次启动都会覆盖 /home/dev/.ssh/authorized_keys，加 key 必须改宿主机源文件；Windows key（stillmoon516@foxmail.com）2026-12-02 已加入（此前只含 peatboy 老 key，导致 oci-dev 报 Permission denied）。
- 旁路由：ImmortalWrt（192.168.31.2）+ OpenClash（Fake-IP TUN-混合，glados.yaml，GLaDOS 订阅至 2027-12-04）。2026-12-02 Windows 任务栏误报断网：覆写设置的 Fake-IP-Filter 列表缺 msftncsi/msftconnecttest（yaml 里有豁免但覆写覆盖了），已把 +.msftncsi.com、+.msftconnecttest.com 加进覆写列表（185–186 行）并应用，图标恢复；列表里另有一条旧笔误 *.msftconnecttest.co（少个 m）未改。2026-11-30 UU 远程连不上公司电脑：配置里唯一一条 REJECT 规则（第 844 行，优先级第 3）拦截 UDP 3478-3479/5349-5350/19302-19309（STUN/TURN 打洞端口），日志反复出现 172.30.233.224 → 28.0.13.187:3478 被拒，域名流量走 DIRECT 正常；该规则 11-29 已在配置里，非 11-30 中午重启引入。Moon 当晚在覆写设置＞规则设置＞自定义规则“优先匹配”加窄例外 - IP-CIDR,28.0.13.187/32,DIRECT,no-resolve 并保存成功（未动订阅文件与全局 REJECT 规则），确认打洞成功、例外已生效。例外按目标 IP 加，局域网内任何设备连该 STUN 服务器都覆盖。Moon 2026-11-30 决定暂不把该 REJECT 改成全量 DIRECT；UU 若换用其他 STUN 服务器 IP 仍会被拦，下次被拦发 REJECT 日志行、按目标 IP 再加例外。172.30.233.224 在 DHCP/ARP/客户端列表里都查不到，旁路由非主网关（网关 192.168.31.1），最可能是 .200/.201/.202 某主机上的 Docker/虚拟机，待 Moon 在那几台主机上核对。OpenClash 里 QUIC 已禁用，QUIC 流量被拦，quic-go GSO 设置实际影响很小。
- Windows 工作电脑 SSH 只用显式 ProxyCommand（不用 -J），命令与坑见 ~/workspace/winpc-ssh.md；git commit 用 -F 文件不用 -m；worktree 里的 agent 不能自己提交（助手核完代提交）；dsh headless --session-id 不能续接 web 主会话。EasyTier 地址已变：hyperpaas-still 由 10.126.126.4 变为 10.126.126.3（2026-12-01 经 OCI easytier-cli peer 核实，.1=n100、.2=ImmortalWrt、.3=hyperpaas-still）；地址动态，变了先在 OCI 跑 easytier-cli peer 查，不要直接问 Moon。
- GitHub SSH 须走 443 端口经出口代理（socat 隧道，hatch-egress-proxy:3128，以 $https_proxy/$HTTPS_PROXY 实际值为准），直连会被重置；每次 git/ssh 须显式传 -i /home/hatch/.ssh/id_ed25519 与 ProxyCommand，不依赖 ~/.ssh/config（进程为 root，passwd 家目录 /root，而 HOME=/home/hatch，~ 会解析到 /root/.ssh）。
- Moon 用 WSL 终端 + fish shell（不用 bash/PowerShell/cmd）：给他的 shell 命令须用 fish 语法，命令替换是 (uuidgen) 不是 $(uuidgen)，环境变量用 set -x 不是 export。引用未设变量会删掉整个参数（bash 只展开为空串），脚本变量用前须 set -x，否则 curl -d 报 requires parameter。 This came from fish curl -d 报错排查 when the user asked for agent 测试脚本排错, recorded 2026-11-27.
- ACP 长连接不等短超时，靠带外检查（会话文件/worktree 文件/进程 CPU）判断，断了重连 + session/resume。详见 ~/workspace/winpc-ssh.md。
- Kapibala 中继 kapibala.asia，Magpie 插件 https://github.com/stillmoon/magpie-kapibala（v0.1.13）。详见 ~/workspace/kapibala-plugin/。
- 助手担任 Moon 的总管，派 worker 干活；Moon 自己合并分支。Moon 2026-11-28 决定：后面干活都用 opencode（不用 dsh）；Moon 自己经 opencode TUI / OpenChamber 看任务进度。
- opencode + OpenChamber（Windows PC，2026-11-27 已打通）：opencode v2.4.2，OpenChamber 自带 server 在 127.0.0.1:28894，API 在 /api 前缀，Basic Auth 密码在 PC 的 %USERPROFILE%\.config\opencode\service.json（现读现用，不记录密码值）；助手经 SSH 隧道调 API 建会话、发任务，OpenChamber 里能看到同一会话；模型是 DeepSeek 经 Magpie。详见 ~/memory/2026-11-27.md。
- opencode 任务完成通知：SSE 已打通（2026-11-27）：订阅须带 directory 参数（GET /api/event?directory=<会话所在目录>），完成事件是 session.execution.succeeded（v2.4.2 无 session.idle），实测延迟约 11-17 毫秒；监听用 curl.exe -N（.NET HttpClient 流式读会挂死），轮询仅作兜底。 This came from opencode SSE 排查 when the user asked for opencode SSE 订阅排查, recorded 2026-11-27.
- Moon 可在 opencode TUI 用 /resume 或经 OpenChamber 只看实时进度，不会打乱助手经 API 的派工；任务正运行时不要往会话里发消息，同时发会互相干扰、可能打断任务，想插话等跑完或跟助手说、由助手经 API 发。 This came from Moon 问 TUI /resume 是否打乱 API 的回复 when the user asked for opencode TUI 查看任务, recorded 2026-11-27.
- opencode 会话归属定为 home（2026-11-27 Moon 决定）：v2.4.2 API 无法把会话挂到指定项目目录，会话一律落在 C:\Users\58368；派发任务时在任务文本里写明工作目录并限定“不要修改该目录以外的任何文件”。 This came from opencode 会话工作目录验证 when the user asked for opencode 会话工作目录, recorded 2026-11-27.
- opencode SSH 中断/挂死兜底（2026-11-27，已写进派工手册）：任务在 PC 的 server 进程里跑、不在 SSH 里，SSH 只是控制通道，断了不丢工作，重连后查会话状态即可；SSE 监听器跑在 PC 上、事件写 PC 本地文件，与 SSH 脱钩；建会话/发任务等短调用一律加 timeout 60，超时先核对状态再决定是否重发，避免重复；两跳 SSH 加心跳；错过 SSE 窗口时改用轮询会话状态拿结果。 This came from opencode SSH 中断/挂死兜底的说明 when the user asked for opencode SSH 兜底策略, recorded 2026-11-27.
- Screenwriter Agent（drama-studio）：一期 = 前端能调用接口测试相关功能（Moon 2026-11-27 纠正：不是“基建改造 only”；接口必须改到位，否则前端没法对接）；除查资料检索能力与图片音频外，其他基础的都是一期要做的。8 工具（read_document、show_document、search_materials、read_file、update_brief、save_attachment、adopt_script、propose）+ 2 技能（编写大纲/编写剧本）；调研（search_web/browse_web/save_image + 调研阶段）放二期；用 AgentScope Harness 原生 function calling；附件与 Resource 独立，不自动入库；一期不灰度；前端是 Moon 自己负责。详见设计合稿（索引）。
- drama-studio 模型链走 hyper-api 网关（dev.hyperpaas-inc.com/hyper-api），非 api.deepseek.com 直连；application-dev.yaml 无 DeepSeek Key，走 hyper-api Key；reasoning_effort 在该链路实测可用。 This came from 助手报的 hyper-api 链路核对 when the user asked for reasoning_effort 实测, recorded 2026-11-28.
- drama-studio workspace.template（application.yml，classpath:/harness/screenwriter/）是 Harness 编剧 Agent 的运行时工作区模板目录：首次 run 时物化成工作区，须含 AGENTS.md；运行时 base prompt 只认 DB agent_config 行，不再读文件兜底。data.sql 是手工执行的一次性初始化脚本，启动时不跑，且用普通 INSERT（重跑固定主键会冲突，不是 INSERT IGNORE）。
- drama-studio 项目规则（7 条）在 Windows PC 项目 AGENTS.md；另有 SQL 风格补充（2026-11-26 Moon 纠正：避免 JOIN SQL，在应用内拼接）——该条未进项目 AGENTS.md。详见索引。
- creation 会话 expectedConversationVersion（CONV_VERSION）必填乐观锁：会话每次变化 version+1，发消息前先 GET /conversation 取当前值；旧值报 CONVERSATION_VERSION_CONFLICT，重拉再发。 This came from CONV_VERSION 作用问答 when the user asked for agent 接口测试, recorded 2026-11-27.
- v2 新建会话 POST /rest/drama/projects/{projectId}/series/{seriesId}/creation/conversation（体 {}）：新建剧集不带会话，须先建剧集、再建会话、再发消息，否则 404 SCOPE_NOT_FOUND；一剧集一会话，重复调返回已有，返回 version 作 CONV_VERSION。 This came from v2 新建会话问答 when the user asked for agent 接口测试, recorded 2026-11-27.
- POST /messages 真实返回包在 {"content": {...}} 里，jq 取 .content.runId // .runId；status QUEUED 且有 runId 即发送成功，勿重发（重发会再建一轮），直接用该 runId 跟 SSE。 This came from 发消息返回排查 when the user asked for agent 接口测试, recorded 2026-11-27.
- 提案：POST /messages 原有，仅 proposalDecision 一期新增；GET /proposals/{id} 原有，新增 resolved_option_id/resolution_text。旧 confirm|reject 标 @Deprecated 未删、不 404；BRIEF_CHANGE 已退役，改简报走 update_brief 或 PATCH /brief；旧 confirm 只标已解决不发消息，agent 未必自动续走（设计推断，未核代码）。 This came from 提案接口新旧口径问答 when the user asked for agent 接口测试, recorded 2026-11-27.
- 本地 7301 是正式应用、非 dev 夹具 runner：POST /rest/drama/projects 无登录会话报 401，须登录会话 Cookie + XSRF token（只带 Cookie 报 403）；FixtureAuth 只放行夹具项目的 /creation 与 /series 路径。 This came from 7301 鉴权排查的回复 when the user asked for 建短片项目, recorded 2026-11-28.
- hyperpaas / hyperpaastest 账号登录 drama-studio 时，示例租户 ID 报 400 登不上，须从开发库只读查该账号真实租户 UUID 才能登录成功。 This came from 登录“深夜外卖”项目时的登录排查 when the user asked for 用 hyperpaas 账号登录建项目, recorded 2026-11-28.

## Commitments（进行中承诺 / 待办）
- 空投 + Binance Earn 每日 09:00 检查；PREDICT TGE 推迟到 12 月初（目标 12-01~15，未确认）；USD1/WLFI 活动到 2026-12-04。
- OpenClash 待升级（Moon 2026-12-02）：.ipk 安装与执行文件位置已按用户指南确认，无需再上路由器核对。
- Mika 阅读记录待还原：2026-11-29 10:16 通知 76–81 章已解锁，第 82 章需 16 书币、Moon 只有 11 个未解开；核对时记录被覆盖成锁着的第 82 章，待 Moon 回原来读到 76–81 的哪一章以便还原。 This came from Mika 阅读记录的还原提醒 when the user asked for Mika 阅读记录还原, recorded 2026-11-30.
- OpenCode Go 月付 $10（2026-11-30 支付宝扣 66.90 元，收据 #2782-2003）正常订阅中，不要误取消；openkodo Go 已退款结清，是另一家。
- g1-acq-plus 已暂停（2026-11-29 Moon 决定，判断“看样子拉闸了”）：Pro 免费试用重试先暂停，换号、等冷却、走 iOS 等他再提再说，不主动推进或提醒。Moon 2026-11-29 06:43 买了 Shadowrocket（$2.99）。
- g1-acq-plus 试付款范围（Moon 2026-11-29 授权）：只试 Pro，Plus 不考虑，Ultra 已死。
- Oracle 邮件转发：Moon 要全部转发，目标邮箱尚未提供（待 Moon 给）。
- 消防验收分支 fix/fire-prompt-facility-rules（0f3e09e）未合并，合并与 xlsx 回填待 Moon 定。
- hyper-ai-spec 眼镜图片识别接口 v3（2026-11-27 Moon 提出）：响应含规范标准、合规要求、现场问题三部分，全新结构与提示词、与现有版本并行；图上得不出长度/面积等数值只要求现场核查，眼镜端只需这三段。待 Moon 确认三点：合规图上现场问题为空数组是否可接受、规范库由谁提供、眼镜端是否按条目 verdict 渲染。设计文档已写（~/workspace/fire-inspection/fire-inspection-v3-design.md，1–10 节）；RAG 实验不写进设计文档。规范库现状：有 ES 向量库（纯文本，单图没法直接做 RAG），v2 用消防库 + 常见问题卡库（建筑院 xlsx）；高频条文 Block 改数据驱动——按设施分组、从 xlsx/detail-block、演示图设施、客户卡片推导候选，人工只做否决不做发明，缺口靠 v3 未覆盖日志闭环补。v3 瘦身：砍 facilitySummary、annotations、sceneConfidence、profession/category、problems[]、checkItems、displaySegments（实测 20 份 v2 响应里全是 null），留 scene、facilities 短列表、clauseBlockVersion、standards、complianceRequirements、siteIssues；黄金用例不用客户那张图（后期标注多会泄题），改用第一批干净图（001 消火栓合格、005 水泵接合器合格、006 水泵接合器不合格、008 疏散标志不合格、010 防火门不合格）；7.4.5 前室场景 2026-12-01 网上找了一轮仍无同时满足 5 条的图，候选与逐项判定在 ~/workspace/fire-inspection/golden-lobby/（详见 ~/memory/2026-12-02.md），仍建议请客户提供无标注原图或实地拍。
- P0 诊断 sink 与 agent 一期后端已合并到 main（2026-11-27）；v4 新链路盲评掉分，skill 效果后面再调（Moon 决定）；file 记录删除是一次性特批，file 表平时是 OSS Key 唯一账本、不删。REALE2E-01 租户 1 会话 + 3 run 及另 5 个既有租户未动，REALE2E-01 是否也清待 Moon 定。
- v2 流式已修复；reasoning_effort low 已接进 agent 分支（未 push），实测推理 token 7308→1486、大纲质量没掉，thinking 等待约 15–30s；推理放出改动范围中（根因 HarnessEventMapper.java:30 丢推理）。Moon 要先看 low 推理原文（4067 字）再定放出与否。待 Moon 定三点：spring-ai 链路是否也加 low、推理事件形态与是否持久化、是否授权一次最低档真实调用验证 hyper-api 是否透传 reasoning_content。三处大纲技能 UPDATE SQL 已出（~/workspace/agent-dispatch/skill-update-20261128.sql，未执行，生产由 Moon 自己跑）；多轮对话场景 ~/workspace/agent-dispatch/agent-chat-scenario-test.sh（5 轮《深夜外卖》，v2 接口）。
- 工具调用诊断已补并合进 main（2026-11-28，未 push）：CreationRunWorker 在工具调用起止事件计时并记一条诊断，只列参数键名、不写参数值；诊断不写数据库，默认 sink noop，用 OSS 须开 DRAMA_GENERATION_LOCAL_MODEL_DIAGNOSTICS_SINK=oss，对象 7 天后随 temp=true 生命周期过期；正常收尾/异常退出/超时取消三路径补记 success=false。上线前还缺三样：桶与 temp=true 生命周期规则确认、部署变量 DRAMA_GENERATION_LOCAL_MODEL_DIAGNOSTICS_SINK=oss + ACCESS_KEY_ID/SECRET/ENDPOINT/REGION 四个非空、真实写入验收。另有四个现存问题待 Moon 定是否修：诊断 event 序号是 sink 实例级全局计数器（超 256 静默丢弃）、sink=oss 但凭据/region 缺失时静默降级 noop、OSS 客户端 region 可空致线上降级、summary==null 时 CreationDiagnosticEvidence.event() 会 NPE。
- 短片大纲技能“聊两句就出大纲”（2026-11-28 Moon 实测）：Moon 选 A 档（先确认人物关系、目标时长、基调/情绪走线三件事，缺一件先问、不自己补）；A 档 SQL（skill-update-20261128-A.sql，仅 SHORT_FILM）Moon 已在生产库执行，dev 库未执行（dev 上 A 档是否生效未证实）。新 SQL skill-update-20261128-B.sql（215 行）覆盖 4 个 agent_skill 行 + agent_config base 行，Moon 自己在生产与 dev 库分别执行（B SQL 仍需单独执行，data.sql 种子只管新库）。SQL-B 的 agent_config UPDATE 覆盖全部租户 screenwriter 行，执行前先 SELECT tenant_id, COUNT(*) 确认范围；另未核实生产 base 行是否全为 model_type='text_to_text'。
- 提示词 md 文件已删、项目只认 DB/data.sql（2026-11-28 Moon 决定，已合进 main 68cbef9）：7 个提示词 md 文件全删，`baseSystemPrompt()` 兜底与 `SkillCatalog.seedDefaults()` 播种逻辑全删；DB prompt 为空时返回 503 / CREATION_UNAVAILABLE /“创作能力暂不可用”，不再静默兜底。`harness/screenwriter/AGENTS.md` 留着（Harness 强制要求）。data.sql 补了 6 行 agent_skill 种子（id 6f0000000000000000000001–0006，outline/script × SHORT_FILM/COMMERCIAL_AD/CORPORATE_PROMO，全局共用无 tenant_id 列）；data.sql 未在真实 MySQL 上执行过（只做了词法校验），新库首次执行时才见分晓。

## Index（索引：什么情况下读、文件在哪里、里面有什么）
- 做 drama-studio Screenwriter Agent 相关工作时：读 ~/workspace/drama-studio-docs/2026-11-25-screenwriter-agent-design.md（定稿：8 工具+2 技能、Harness 配置、提案/brief/附件规则、接口 v2）；实施清单、前端集成文档、skill-variant review 在同一目录。
- 查 drama-studio 项目规则时：读 Windows PC 项目 AGENTS.md（C:\Users\58368\IdeaProjects\drama-studio\AGENTS.md，7 条，canonical；dsh 会自动读项目根目录 AGENTS.md，2026-11-27 已确认生效）；本地镜像 ~/workspace/drama-studio-AGENTS.md（改动以 PC 端为准）。
- 要 SSH 到 Windows 工作电脑或派 dsh 干活时：读 ~/workspace/winpc-ssh.md（显式 ProxyCommand、-o 心跳、Windows cmd 坑、git commit -F、SSH 挂死/ACP 超时教训）；给其他 agent 的连接指南 ~/workspace/connection-guide-oci-windows.md；派工 playbook 见 ~/workspace/custom-skills/dispatch_dsh_workers/SKILL.md（内含 Hermes/dsh 解压 no-toFile 规则）。
- 查 agent 一期派工进度时：读 ~/workspace/agent-dispatch/check-session.py（阶段检查脚本）；stage-watch cron（45 分钟，goal drama-studio-screenwriter-agent）；静默规则：45 分钟检查无新汇报时先读会话文件末行时间，<60 分钟不打扰，>60 分钟发 alert。
- 查大纲/脚本编辑接口时：读设计合稿（大纲/脚本编辑均产生新版本，不原地改；run 进行中互斥）。
- 查大模型合片（shot-merge）细节时：读 ~/workspace/research/drama-studio-merge-integration.md（合片方案）。
- 查妻子/家人时：读 ~/memory/people/yue-liang.md（微信备注 🌙、称 老婆/宝宝）。
- 查某天原始记录时：读 ~/memory/2026-11-*.md（日报，MEMORY.md 的溯源底稿）。
- 查 Kapibala 细节时：读 ~/workspace/kapibala-plugin/（插件源码与文档）。
