# Workspace Synchronization

本目录记录通过 Git 在多台电脑之间同步工作区的通用规则。

## Initial setup

将仓库地址替换为自己的仓库：

```powershell
git clone https://github.com/<YOUR_GITHUB_USERNAME>/<YOUR_REPOSITORY>.git `
  <WORKSPACE_ROOT>
```

在每台电脑分别完成 Git 凭据管理器或浏览器授权。不要把密码或令牌写入仓库。

## Before work

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File <WORKSPACE_ROOT>\scripts\Sync_Pull.ps1
```

脚本只允许在工作区干净时 fast-forward only 拉取。

## After work

先检查整个仓库：

```powershell
git -C <WORKSPACE_ROOT> status --short --branch
git -C <WORKSPACE_ROOT> diff

powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File <WORKSPACE_ROOT>\scripts\Check_Sync_Safety.ps1 `
  -Workspace <WORKSPACE_ROOT>
```

`Sync_Push.ps1` 会执行 `git add --all`，随后提交并推送整个工作区。只有全部变化
都已检查、都应进入同一提交并已获得明确授权时才能运行。

## Shared Codex configuration

可移植文件：

```text
codex_shared/AGENTS.md
codex_shared/config_shared.toml
codex_shared/plugins_manifest.md
```

应用命令：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File <WORKSPACE_ROOT>\scripts\Apply_Codex_Shared.ps1 `
  -Workspace <WORKSPACE_ROOT>
```

脚本会备份当前用户的 `~/.codex/AGENTS.md` 和 `config.toml`。应用前应先阅读
共享文件。

## Never synchronize

- authentication files and access tokens;
- session databases, logs and caches;
- browser login and OAuth state;
- device IDs and trusted-project state;
- plugin binaries and machine-specific runtimes.

不要在多台电脑同时修改同一批文件。
