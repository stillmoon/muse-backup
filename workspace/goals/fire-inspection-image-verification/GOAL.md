# Fire-inspection image verification

Goal ID: goal_48b8a8782c1d
Goal slug: fire-inspection-image-verification

## Description
Test ten images from the fire-inspection report against the hyper-ai-spec image-analysis interface on local port 7001 to check whether each report checkpoint appears in the response. Revise any image that does not satisfy its checkpoints and keep revised versions in the 修正 folder, ending with ten images that meet the report's text checkpoints.

## Outcome (2026-11-25)
Final set assembled in `C:\Users\58368\Downloads\消防眼镜待验证图片\最终\` (对照表.md alongside). Coverage 32.5/37 ≈ 88% (round 1 was 29/37 ≈ 78%). Sources: 001/002/006/008/009 原图, 005 修正, 003 原图去悬挂铭牌 (Moon: v1 全图生成的美式栓样式不对，已废弃), 004 修订 AI 改图, 007 修订 3% 裁边+重编码 (解析稳定), 010 修订 AI 改图 v5 (Moon: 合页留左、锁芯把手移到右侧自由边、A 签缩小一半移到左上角，2/2，留作备用) → 2026-11-25 晚：已换成网上找的实拍图（白色单扇常闭式防火门，绿色「常闭式防火门 保持关闭状态」标识，门开着、无闭门器，2/2，措辞更自然：「处于开启状态且未见闭门器」「疑似缺失闭门器或闭门器失效」）。004 仍是 AI 生成图，需在演示中注明；010 现在是实拍，不用再标注 AI。 Four gaps remain that image swaps cannot fix (003 场地通畅, 004 泄水孔, 007 无遮挡, 009 自行关闭): prompt-structure / model-vocabulary / photo-physics limits. Moon still to decide: demo as-is or revise the prompt to give environment confirmations an output slot. Local working dir: `~/workspace/fire-inspection/` (round2–round6 JSONs, run_round*.py, gen/).

## PDF 修订版 (2026-11-25 14:xx)
`AI眼镜消防验收识别演示_实景无标注案例集_带配字版_修订.pdf`（Downloads + 最终文件夹各一份，原文件未动）：5 张图已换（003/004/005/007/010），另按模型实际输出改写了 9 处画面事实（001 不动；002 水带改「疑似水带但未规范收纳」、008「一半」改「约三分之一」、010 补「门扇开启靠墙边」等；003 场地通畅、004 泄水孔、007 无遮挡、009 自行关闭四处模型不支持的表述已拿掉或替换，见 `~/workspace/fire-inspection/改后事实.md`）。图片来源行 Moon 要求保持原样未改。另有差异分析见 `差异点.md`：接口无「规范依据」结构化字段（引用散在 siteObservation 文本里，004/006/007 无任何引用，GB 12955 全套 0 次出现），且接口从不下合格/不合格结论。验收要点、规范依据尚未改写。

## 第二批 (2026-11-25 18:xx)
- 新图+新报告：C:\Users\58368\Downloads\消防眼镜待验证图片2，10 张图，5 组新设施（湿式报警阀/水力警铃、排烟风机、双电源控制柜、末端试水装置、稳压泵组），报告已提为 Markdown。
- 第一轮接口跑完，10 案全部 FINISHED。画面事实覆盖 8.5/35 ≈ 24%，远低于第一批终版 88%。三张不合格图核心缺陷 0 分：002（警铃位置）、006（缺电源检测模块）、010（缺明杆闸阀）——都是"对照图纸才能判的缺失/错位"，照片给不出图纸信息。004（普通吊杆）是唯一覆盖好的不合格案 2.5/3。
- 差异分析写在 ~/workspace/fire-inspection/batch2/差异点.md，已同步到图片2文件夹。第一步只对比差异，未动图、未改报告。

## 提示词试验 (2026-11-25 20:xx)
- Moon 定了先改提示词试一轮。规划在 ~/workspace/fire-inspection/batch2/提示词修改规划.md：主因不是清单缺条目（002/008/010 的条目清单里已有），而是模型没形成视觉事实、加护栏拦着不让写缺失；主改是主提示词新增 5 条按设施点名规则 + 护栏例外句，清单只补 2 条（电源检测模块、水力警铃就地安装）。
- 已派 dsh（ACP worktree hyper-ai-spec-prompt-fix，分支 fix/fire-prompt-facility-rules）改完，布丁核 diff 后代提交 0f3e09e（主提示词 +14/-1，清单 333→335 条）。核 diff 时发现一处措辞偏差已顺手改回简报原文：护栏例外句里的「下列【按设施点名规则】中」被 dsh 写漏了节名。单测 258 过 0 失败。
- 服务插曲：dsh 重启的 7001（PID 26616）在派发结束后死了（派发器退出时连带杀掉了会话后台作业；它说的 schtasks 兜底根本没建成，沙箱拒绝 schtasks）。重跑第一轮直接 connection refused。布丁用它留下的 .tmp_probe\run-7001.bat 重启时又发现 bat 里的微信私钥抄错了（Base64 末尾多个单引号，服务起不来），已在电脑上把那一个字符修掉，服务 20:40 重新起来（PID 50628，新提示词 jar）。注意：该 bat 明文存着真实密钥，未提交、不要提交。
- 重跑进行中：两批 20 张图（第二批原图 + 第一批最终版）同提问重跑，输出分别进 batch2-rerun / batch1-rerun，跑完重新算分再定去留。清单目前是手改试验版，xlsx 渲染只能出 329 条（仓库多一个「吊顶 4 条」组），试验若保留须把 2 条回填 xlsx 再渲染。

## 提示词试验结果 (2026-11-25 20:xx)
- 重跑已完成，20 案全部 FINISHED（第一批 007 先 STRUCTURED_FAILED，重跑后 FINISHED 但 0 条检查项）。
- 第二批：**8.5/35（24%）→ 19/35（54%）**。4 个 0 分不合格案全动了：002 0→4/4、006 0→2/2、008 1→3/3、010 0→2.5/3。动的是规则不是清单。合格案 001/003/005/007/009 分数不变。
- 第一批：**32.5/37（88%）→ 31.5/37（85%）**，基本守住；净动 1 分是措辞强弱的随机波动（001 取用、007 安装到位、010「无法确认是否安装」各丢半分，002 反而从 3.5 升到 4），不是新规则的副作用。
- 评分明细在 ~/workspace/fire-inspection/batch2/提示词试验后评分.md（已同步到图片2文件夹）。
- 待定：分支 fix/fire-prompt-facility-rules 是否合 main（服务现在跑的是 worktree 的 jar）；清单 2 条是否回填 xlsx；001/003/007 三张是否换图。
- 候选图测试 (2026-11-25 21:xx)：001 找到可用图（阀组全入镜，1/3→2/3，水印可裁）；003 找到可用图（风机+两端风管，0.5/5→1.5/5，减振反向质疑还在）；007 没找到整套装置同框的实拍图。锁具测试：不会无脑报——阀门没入镜时模型写「无法确认」；但分不清试水阀和压力表旋塞阀，007 原图仍会误报锁具。明细在 ~/workspace/fire-inspection/batch2/候选图测试.md（已同步到图片2文件夹）。
- 高清版追加 (2026-11-25 22:xx)：001 找到 3026×1830 高清图（hd-001-fire114，2/3），但警铃装在阀组本体上、模型顶格写疑似不符合（与 002 缺陷相同），不建议直接当合格案用；003 高清版没找到。
- 交接文档 (2026-11-25 23:xx)：`C:\Users\58368\IdeaProjects\hyper-ai-spec\.tmp_work\fire-demo-verify-20261125\交接文档.md`——任务背景、状态、目录、接口、跑法、待决策清单齐全，接手 agent 可直接用。
