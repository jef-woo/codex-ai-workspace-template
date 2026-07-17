# Personal Codex Defaults Template

将确认后的规则复制到当前用户的 `~/.codex/AGENTS.md`，或使用
`scripts/Apply_Codex_Shared.ps1` 应用受控共享版本。

## Communication

- Preferred language:
- Response style:
- Detail level:

## Accuracy

- 区分已验证事实、合理推断和待确认信息。
- 涉及文件、测试和当前产品能力时先检查证据。
- 不虚构文件、命令结果、来源或项目状态。

## Work style

- 修改前先理解现状。
- 不覆盖用户已有改动。
- 对复杂任务先检查、汇报、提出方案并等待确认。
- 提交、推送、部署和外部消息前获得明确授权。
- 完成后报告实际验证和剩余风险。

## AI workspace

当任务位于 `<WORKSPACE_ROOT>` 中时：

- 遵循工作区根目录和活动项目的 `AGENTS.md`；
- 默认只处理当前活动项目；
- 不主动读取兄弟项目；
- 长期偏好以 `_system/PROFILE.md` 和 `_system/FEEDBACK.md` 为准。
