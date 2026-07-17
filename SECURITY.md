# Security

## Do not commit

- passwords, API keys, access tokens or private keys;
- `.env` files other than documented examples;
- Codex authentication files, session databases, logs or caches;
- browser profiles, cookies or OAuth state;
- device identifiers or trusted-project state;
- private server addresses, internal paths or personal data.

Run before every publication:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File .\scripts\Check_Sync_Safety.ps1 `
  -Workspace .
```

If sensitive material was committed, removing it from the latest working tree is
not sufficient. Revoke exposed credentials and clean Git history before sharing.
