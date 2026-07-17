# Deployment Guide

## Prerequisites

- Windows PowerShell 5.1 or PowerShell 7;
- Git for Windows when Git synchronization is needed;
- Codex installed and signed in;
- permission to create files under the chosen workspace path.

Codex product features, plugins and configuration keys can vary by version and
account. Check current official documentation before enabling optional settings.

## 1. Obtain the workspace

Fork, use the GitHub template, clone or download this repository into a path of
your choice. This guide calls it `<WORKSPACE_ROOT>`.

Example:

```powershell
git clone https://github.com/<YOUR_GITHUB_USERNAME>/<YOUR_REPOSITORY>.git `
  <WORKSPACE_ROOT>
```

Do not clone it inside another tracked Git repository.

## 2. Review defaults

Read:

```text
AGENTS.md
_system/PROFILE.md
_system/FEEDBACK.md
_system/sync/codex_shared/AGENTS.md
_system/sync/codex_shared/config_shared.toml
```

Edit the templates to match your language, confirmation boundaries and work
style. Do not add credentials.

## 3. Apply shared Codex instructions

The following command backs up the current user's `AGENTS.md` and `config.toml`
before applying the portable settings:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File <WORKSPACE_ROOT>\scripts\Apply_Codex_Shared.ps1 `
  -Workspace <WORKSPACE_ROOT>
```

Read the script and shared files before running it. Restart Codex afterward.

Plugins, connectors, OAuth, browser sessions and device runtimes are not copied.
Install or authorize only what you need on each computer.

## 4. Create a project

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File <WORKSPACE_ROOT>\scripts\New-AIProject.ps1 `
  -Name "example_project" `
  -Kind project
```

For a learning topic, use `-Kind learning`.

Fill in:

```text
knowledge/CHARTER.md
knowledge/STATE.md
AGENTS.md
```

Then open the specific project directory in Codex.

## 5. Configure Git identity locally

Set identity in this repository only:

```powershell
git -C <WORKSPACE_ROOT> config user.name "<YOUR_GIT_NAME>"
git -C <WORKSPACE_ROOT> config user.email "<YOUR_GIT_EMAIL>"
```

Do not put real identity values into files intended as public templates.

## 6. Synchronize safely

Before work:

```powershell
git -C <WORKSPACE_ROOT> status --short --branch
powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File <WORKSPACE_ROOT>\scripts\Sync_Pull.ps1
```

Before publishing changes, inspect the entire repository and run:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File <WORKSPACE_ROOT>\scripts\Check_Sync_Safety.ps1 `
  -Workspace <WORKSPACE_ROOT>
```

`Sync_Push.ps1` stages all workspace changes, commits and pushes. Use it only
after reviewing the complete repository and explicitly approving those actions.

## 7. What stays local

Never synchronize:

- Codex authentication and session databases;
- logs, caches and temporary runtime files;
- browser login and OAuth state;
- installation IDs or device fingerprints;
- plugin binaries and device-specific runtimes;
- passwords, private keys or access tokens.
