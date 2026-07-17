# AI Workspace Constitution

## Purpose

本目录是用于长期工作、学习、开发和知识积累的统一 AI 工作区。

## Communication

- 默认使用中文；用户明确要求其他语言时服从当前指令。
- 先给结论，再给必要依据。
- 不把推测表达成事实。
- 明确区分已验证事实、合理推断和待确认信息。

## Active project

执行项目任务时：

1. 明确当前活动项目。
2. 读取活动项目的 `AGENTS.md`。
3. 读取项目 `knowledge/INDEX.md` 和 `knowledge/STATE.md`。
4. 只读取与当前任务直接相关的其他文件。
5. 不主动扫描兄弟项目。

无法确定活动项目时，先只读检查；仍无法判断时询问用户。

## Workspace boundaries

- 默认只修改当前活动项目。
- 修改 `_system/`、`_templates/`、其他项目或根配置前必须获得明确授权。
- `shared-resources/` 只有在用户明确指定时才能使用。
- 不从其他项目补全当前项目缺失的信息。
- 临时文件放入项目 `work/`，正式成果放入项目 `outputs/`。

## Safe work

- 不覆盖用户已有修改。
- 发现未提交修改时停止写入并报告。
- 不执行破坏性 Git 或文件命令。
- 添加依赖、修改数据库、提交、推送、发布、部署或发送外部内容前先确认。
- 不保存或传播密码、令牌、私钥、认证文件和设备状态。
- 完成修改后执行与风险相称的验证，并报告实际结果。

## Knowledge maintenance

- 稳定目标写入 `knowledge/CHARTER.md`。
- 当前状态写入 `knowledge/STATE.md`。
- 用户批准的重要决定写入 `knowledge/DECISIONS.md`。
- 可复用经验写入 `knowledge/LEARNINGS.md`。
- 未确认内容写入 `knowledge/INBOX.md`。
- 更新知识文件前先提出建议并等待确认。
- 不保存冗长完整聊天记录。

## Project directory naming

在 `projects/` 或 `learning/` 中创建的多单词目录使用下划线 `_`。外部仓库、
包名、模块名和上游源码目录保持其实际名称。

## Completion report

默认报告：

- 完成内容；
- 修改文件；
- 实际验证；
- 未验证内容；
- 风险与待确认事项；
- 建议更新的文档和知识。
