# Codex 日常使用与跨电脑同步指南

本指南中的 `<WORKSPACE_ROOT>` 表示用户选择的工作区根目录。

## 一页速查

### 开始前

1. 确认另一台电脑没有尚未推送的工作。
2. 检查整个工作区 Git 状态。
3. 工作区干净时使用 fast-forward only 拉取。
4. 在 Codex 中打开具体项目目录。
5. 新任务先读取项目规则和当前状态。

### 结束后

1. 总结完成内容、验证结果和风险。
2. 提议需要更新的知识文件。
3. 用户确认后再写入长期知识。
4. 检查整个仓库差异并运行安全扫描。
5. 用户明确确认后再提交和推送。

## 1. 开始任务前同步

```powershell
git -C <WORKSPACE_ROOT> status --short --branch
```

只有工作区干净时才运行：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File <WORKSPACE_ROOT>\scripts\Sync_Pull.ps1
```

如果存在本地修改，停止拉取。不要自动执行 `stash`、`reset --hard`、清理或
覆盖。

可向 Codex 发送：

```text
请只读检查 <WORKSPACE_ROOT> 的 Git 状态和差异。
按项目归类未提交修改并说明风险。
不要暂存、提交、储藏、还原、拉取或推送。
```

## 2. 打开项目

优先在 Codex 中打开：

```text
<WORKSPACE_ROOT>\projects\<project_name>
```

或：

```text
<WORKSPACE_ROOT>\learning\<topic_name>
```

不要默认打开或扫描无关项目。打开后确认项目根目录正确。

## 3. 通用项目开场提示词

```text
当前项目根目录是：<PROJECT_ROOT>。

请先读取该目录的 AGENTS.md、knowledge/INDEX.md 和
knowledge/STATE.md，只读取与本次任务直接相关的其他文件。

读取后先汇报：
- 已确认事实；
- 当前项目状态；
- 未确认信息；
- 本次建议目标；
- 需要我确认的操作。

暂时不要修改文件、安装依赖、连接外部系统、提交或推送。
```

## 4. 学习任务开场提示词

```text
请按照项目 AGENTS.md 的启动顺序读取当前学习状态。

先汇报：
- 当前学习阶段；
- 已有掌握证据；
- 尚未确认的基础；
- 本次建议的一个可验证目标；
- 是否需要外部资料、服务器或文件修改。

先讲清直觉，再进入术语、公式、源码和工程应用。
暂时不要更新长期知识文件；结束时先提出建议，等我确认。
```

## 5. 换电脑继续

Git 同步文件和知识记录，不同步 Codex 桌面对话、认证或会话数据库。

拉取完成后新建任务并发送：

```text
这是从另一台电脑继续的任务。
请先读取项目 AGENTS.md、knowledge/INDEX.md、knowledge/STATE.md、
CONTINUE_HERE.md 和相关的 DECISIONS/LEARNINGS。

先汇报上次已完成内容、当前阻塞、未确认信息和建议下一步。
不要依赖旧电脑聊天记录，也不要修改文件，等我确认目标。
```

如果项目没有 `CONTINUE_HERE.md`，以 `STATE.md` 和正式任务交接文件为准。

## 6. 复杂任务

```text
请先只读检查当前项目实际状态和相关资料。
汇报已验证事实、问题、影响范围和缺少的信息。
然后提出实施方案、准备修改的文件和验证方式。
不要实施，等我确认方案。
```

## 7. Bug

```text
请先尝试复现问题，检查代码和环境，定位根本原因。
给出复现证据、原因、影响和修复方案。
不要修改文件，等我确认修复方案。
```

## 8. 用户手动修改文件后

```text
我已经手动修改了相关文件。
请重新读取文件并重新检查 Git 状态，不要基于旧版本继续。
先汇报新状态和是否需要调整方案。
```

## 9. 允许实施

```text
我确认刚才的方案。
请严格按确认范围实施，不扩大任务范围。
完成后执行轻量验证，检查最终 diff 和 Git 状态。
不要提交或推送。
```

## 10. 任务结束

```text
请总结本次：
- 完成结果；
- 修改文件；
- 关键实现或学习证据；
- 已执行的验证及结果；
- 未验证内容；
- 风险和待确认事项；
- 下一步建议。

判断是否产生需要写入知识库的持久信息。
先列出建议更新的文件和内容，不要立即修改，等我确认。
```

确认知识更新后：

```text
我确认上述知识文件更新。
只写入已确认内容，不记录完整聊天。
完成后检查相关差异和整个仓库 Git 状态。
不要提交或推送。
```

## 11. 提交前检查

```text
请只读检查 <WORKSPACE_ROOT> 的完整 Git 状态和差异。
按项目列出所有修改、未跟踪文件和敏感信息风险。
运行同步安全检查。
给出建议提交范围和提交说明。
不要暂存、提交或推送，等我确认。
```

手动检查：

```powershell
git -C <WORKSPACE_ROOT> status --short --branch
git -C <WORKSPACE_ROOT> diff

powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File <WORKSPACE_ROOT>\scripts\Check_Sync_Safety.ps1 `
  -Workspace <WORKSPACE_ROOT>
```

## 12. 提交和推送

```text
我确认按刚才列出的范围提交并推送。
提交说明使用：<COMMIT_MESSAGE>。
提交前再次检查暂存差异和敏感信息。
不要包含其他项目或无关文件。
```

`Sync_Push.ps1` 会扫描安全风险、获取远端、执行 `git add --all`、提交并推送。
只有整个工作区的全部变化都经过检查并应属于同一提交时才能运行。

更安全的项目范围流程：

```powershell
git -C <WORKSPACE_ROOT> add -- <PROJECT_RELATIVE_PATH>
git -C <WORKSPACE_ROOT> diff --cached
git -C <WORKSPACE_ROOT> commit -m "<COMMIT_MESSAGE>"
git -C <WORKSPACE_ROOT> push origin main
```

## 13. 冲突和失败

- 拉取失败时先区分本地修改、分支分叉、认证、代理和网络问题；
- 推送失败但提交成功时，本地提交仍然存在，不要重复提交；
- 两台电脑冲突时停止继续修改，不自动选择一边覆盖另一边；
- 不运行 `reset --hard`、强制推送或未经确认的历史重写。

## 14. 不同步内容

- Codex 认证和会话数据库；
- 日志、缓存、附件和临时运行数据；
- 浏览器登录与 OAuth 状态；
- 安装 ID 和设备指纹；
- 插件二进制缓存和设备运行时；
- 密码、令牌、私钥和个人敏感信息。
