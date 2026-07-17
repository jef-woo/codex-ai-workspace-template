# Publication Checklist

Before making a repository public:

- [ ] Remove `.git` history copied from another repository.
- [ ] Review every tracked and untracked file.
- [ ] Replace usernames, emails, repository URLs and account IDs.
- [ ] Remove private IP addresses, hostnames, SSH users and server paths.
- [ ] Remove local user paths, proxy settings and device identifiers.
- [ ] Remove personal projects, learning records and private decisions.
- [ ] Remove credentials, `.env`, private keys, auth files and databases.
- [ ] Run `scripts/Check_Sync_Safety.ps1`.
- [ ] Search for email addresses, IPv4 addresses and home-directory paths.
- [ ] Confirm optional Codex settings do not assume a model, plan or entitlement.
- [ ] Confirm plugin lists are examples rather than copied authorization state.
- [ ] Review the license and README.
- [ ] Create a new Git history for the public repository.

If a credential ever entered Git history, revoke it and clean the history before
publication.
