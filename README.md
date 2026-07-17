# Codex AI Workspace Template

一个面向 Codex 的可移植工作区模板，用于长期项目、系统学习、知识沉淀和跨电脑
Git 同步。

本仓库不包含任何账户、凭据、个人项目、设备状态、会话数据库或 Git 历史。

## 主要能力

- 根目录与项目级 `AGENTS.md` 规则；
- 工作项目和学习项目模板；
- 结构化 `knowledge/` 知识库；
- 创建项目、同步和敏感信息检查脚本；
- 可选的共享 Codex 配置应用流程；
- 新任务、任务结束和跨电脑继续的提示词指南。

## 目录

- `_system/`：工作流、边界、个人偏好空白模板和同步说明；
- `_templates/`：工作项目与学习项目模板；
- `projects/`：工作、开发和创作项目；
- `learning/`：课程、技能和研究主题；
- `shared-resources/`：经明确授权后跨项目使用的资料；
- `archive/`：结束或暂停的项目；
- `scripts/`：初始化、安全检查和同步脚本；
- `docs/`：部署与发布检查指南。

## 快速开始

1. Fork、Use this template 或下载本仓库。
2. 将仓库放到你选择的目录，以下统一称为 `<WORKSPACE_ROOT>`。
3. 阅读 [`docs/DEPLOYMENT.md`](docs/DEPLOYMENT.md)。
4. 根据自己的偏好编辑：

```text
_system/PROFILE.md
_system/FEEDBACK.md
_system/sync/codex_shared/AGENTS.md
_system/sync/codex_shared/config_shared.toml
```

5. 在 Codex 中打开具体项目目录。

## 创建项目

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File <WORKSPACE_ROOT>\scripts\New-AIProject.ps1 `
  -Name "my_project" `
  -Kind project
```

创建学习主题时使用 `-Kind learning`。

## 安全原则

- 不提交密码、令牌、私钥、认证文件或 `.env`；
- 不提交 Codex 会话数据库、日志、缓存和浏览器状态；
- 运行同步脚本前检查整个仓库差异；
- `Sync_Push.ps1` 会暂存整个工作区，使用前必须确认范围；
- Git 提交、推送、部署和外部消息应由用户明确确认。

## 免责声明

Codex 的功能、配置项、插件可用性和界面可能随版本、账户与平台变化。使用前请
核对当前官方文档，并按本机环境调整配置。

## License

[MIT](LICENSE)
