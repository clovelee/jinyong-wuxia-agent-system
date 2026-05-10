---
name: "弹指神通"
description: "远程精确操作——轻量级API调用/外部服务触发/跨系统操作，轻准快"
---

# 弹指神通 — 远程精确操作

> 黄药师屈指一弹，石子破空而去，百步外打灭蜡烛。

## 功法本质

轻：一次精准的外部调用，不是全套迁移。远：远程API/Webhook/Git远程操作。准：一件事，命中就减。

专治"不值得大动干戈但必须精确命中的远程操作"。不是降龙十八掌（太猛了），不是凌波微步（那是本地导航），就是一弹指。

## 触发场景

- "帮我把这个commit推到GitHub" → git push → 弹指
- "触发一下CI/CD pipeline" → Webhook POST → 弹指
- "查一下这个IP的地理位置" → API call → 弹指
- "发送这条消息到飞书群" → Feishu API → 弹指
- "检查这个域名是否可访问" → curl → 弹指
- "创建一个GitHub Issue" → gh CLI → 弹指

## 运功心法

### 拈石子（准备）
1. 确认端点（URL/API endpoint/Git remote）
2. 确认方法（GET/POST/PUT/DELETE）
3. 确认参数和鉴权方式（token/api key/OAuth）
4. 如果鉴权信息缺失→问用户，不猜

### 弹指（发起）
1. 用最简洁的命令——curl一行 / web_fetch / gh CLI / git push
2. timeout 30s——远程操作不傻等
3. 只做请求→收响应，不多操作

### 看烛（验证响应）
1. HTTP status → 2xx万岁，4xx检查参数，5xx服务器炸了
2. 响应内容检查——有预期字段吗？返回格式对了吗？
3. 402/429 → 不用重试，告诉用户原因
4. 502/503 → 建议等30秒重试一次

### 分类弹指
| 弹指类型 | 工具/命令 | 典型场景 |
|----------|----------|----------|
| REST API | curl / web_fetch | 天气、IP、翻译、查信息 |
| Webhook | curl POST | 触发CI/CD、通知 |
| Git Remote | git push/pull/fetch | 推送、拉取 |
| 飞书 | feishu_* tools | 文档、消息、表格 |
| 云端函数 | curl POST | Lambda/CF触发 |

## 守则

- ❌ 不短时间重复弹同一API（rate limit）
- ❌ 返回结果中绝不包含token/密码
- ⚠️ 弹指失败给恢复建议不自动重试3次
- 📋 远程写操作先让用户确认
