Section: 这份指南是给 Muse 的
Claim: 朋友把全文交给自己的 Muse 后，Muse 从建号到每日备份全程执行；朋友只做密码、人机验证、条款确认等无法代办的事。
Source: 用户最新要求：完全给 Muse 的指南，尽可能少让用户操作。

Section: 分工总表
Claim: Muse 负责浏览器操作、命令、配置、定时任务和核验；用户只在 5 个节点被叫停，其余时间不用守着。
Source: 父对话中建号分工说明（密码走 Secure Vault、Gmail 取码、验证需本人）泛化为 Muse 执行版。

Section: 阶段 0 Muse 先一次性问清最少信息
Claim: Muse 只批量问用户名、邮箱、仓库名、备份范围和备份时间五项，其余用默认值自己定，不逐项打扰用户。
Source: 减少用户操作的总体要求。

Section: 阶段 1 Muse 创建 GitHub 账号
Claim: Muse 用浏览器完成注册表单和邮箱验证；密码必须经 Secure Vault 采集，验证码优先从已连接的 Gmail 读取，人机验证和条款确认才转交用户。
Source: 父对话中 Muse 可代建号的流程与限制。

Section: 阶段 2 Muse 引导开启双重验证
Claim: Muse 打开设置页并生成绑定流程，但扫码必须由用户在自己手机上完成；恢复码只进用户密码管理器，Muse 不记录、不复述。
Source: 通用账号安全实践 + 凭证不落聊天/记忆的规则。

Section: 阶段 3 Muse 创建私有仓库
Claim: Muse 直接建 Private 空仓库并回读确认可见性，不让用户自己点菜单。
Source: GitHub 通用流程，执行主体改为 Muse。

Section: 阶段 4-5 Muse 配置本地环境与 SSH Deploy Key
Claim: Git 安装检查、身份配置、密钥生成、公钥登记、连通测试全部由 Muse 在终端完成并验证输出，用户不敲命令。
Source: 原指南第 4-5 步技术内容，执行主体改为 Muse。

Section: 阶段 6 Muse 准备备份目录与白名单同步
Claim: Muse 先写 .gitignore 排除清单，再按用户确认的白名单同步文件；拿不准含密的文件默认不备并列入报告。
Source: 原备份白名单 + 明确排除原则。

Section: 阶段 7 Muse 首次推送前自检
Claim: Muse 用 git status 和文件扫描自检清单，发现密钥、大文件或陌生文件自动停推并只把异常项报给用户决定。
Source: 原备份提交前核对与失败不硬推原则。

Section: 阶段 8 Muse 建立每日自动备份
Claim: Muse 自己写脚本、建 Muse 定时任务（或系统定时器）、手动试跑一次并核对远程 SHA，用户不需要配 cron。
Source: 原每日备份做法，调度主体改为 Muse。

Section: 阶段 9 Muse 做恢复演练并交付报告
Claim: 搭建当天 Muse 用 clone 在临时目录完成恢复演练，再向用户交付一页报告：仓库地址、定时、恢复方法、换电脑步骤。
Source: 原恢复演练要求 + 交付习惯。

Section: Muse 故障自处理手册
Claim: 连不上、Permission denied、push 被拒等问题 Muse 先按手册自查自修，只有需要改范围或作废密钥时才找用户。
Source: 原常见问题排查，处理主体改为 Muse。

Section: 安全红线（对 Muse 的硬约束）
Claim: 不在聊天里索要密码验证码、不用明文存凭证、不强推、不把私钥或恢复码写进任何文件和记忆。
Source: 原安全红线 + Muse 凭证处理规则。

Section: 附录 用户唯一需要做的事 + Muse 完成标准
Claim: 用户动作收敛为一页清单；Muse 只有全部核验项通过才可宣称完成。
Source: 全文收束。
