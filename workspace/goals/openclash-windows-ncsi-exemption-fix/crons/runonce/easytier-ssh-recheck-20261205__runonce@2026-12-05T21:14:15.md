---
id: easytier-ssh-recheck-20261205
title: 晚间复查 EasyTier 隧道是否恢复
enabled: true
owner: goal:openclash-windows-ncsi-exemption-fix
mode: task
schedule:
  kind: runonce
  timezone: Asia/Shanghai
  at: 2026-12-05T21:14:15
delivery:
  - chat_id: 2053133b-05cd-4839-bf86-803ee073c2a1
metadata:
  tags: [cron:timing-window:3600s]
  originating_chat_context_json: '{"chat_id":"2053133b-05cd-4839-bf86-803ee073c2a1","origin_provider":"main","chat_kind":"direct","event_kind":"message","require_mention":false}'
  presentation_locale: en-US
---
复查 EasyTier 隧道是否自恢复（2026-12-05 中午 OpenClash 断网事件的尾巴）。

背景：旁路由 ImmortalWrt（192.168.31.2）OpenClash 的 US 节点故障已处理（订阅域名直连规则已加、订阅 UA 已改 mihomo/clash.meta、配置格式已与本机一致；US 节点不稳定，Default Proxy 是否切 TW 待 Moon 定）。EasyTier 数据面自 12-05 约 12:57 起断：OCI 到路由器 10.126.126.2 的 22/80/9090 全连不上、ping 全丢，peer 列表仍显示 p2p 在线。助手公钥已在路由器 /etc/dropbear/authorized_keys 且权限已修，隧道一恢复 SSH 即可用。

任务：经 OCI 跳板测 SSH 到路由器，只测连通性，不改任何配置：
timeout 40 ssh -o ServerAliveInterval=30 -o ServerAliveCountMax=3 -i /home/hatch/.ssh/id_ed25519 -o StrictHostKeyChecking=accept-new -o ConnectTimeout=15 -o BatchMode=yes -o ProxyCommand="ssh -o ServerAliveInterval=30 -o ServerAliveCountMax=3 -i /home/hatch/.ssh/id_ed25519 -o StrictHostKeyChecking=accept-new -W %h:%p root@163.192.26.186" root@10.126.126.2 'id; hostname; date'
若超时，再在 OCI 上跑 easytier-cli peer 看 ImmortalWrt 的延迟/丢包，并测 22/80/9090 端口连通性（/dev/tcp）。

汇报（中文，简短）：恢复了就说隧道已恢复、SSH 可用；仍断就一句话说明，并提醒在路由器重启 easytier 是恢复办法（Moon 还没决定，不要替他操作）。同时把结果记到跟踪项 goal_e7349a7acb0c。不要重复中午的诊断过程。
