# mailserver

Mail for `voidmails.com`: [docker-mailserver](https://docker-mailserver.github.io/docker-mailserver/latest/)
(Postfix, Dovecot, Rspamd) on the shared Hetzner server, deployed with the
[ci-blueprints](https://github.com/Voidmails/ci-blueprints) pipeline. Production only: there is no
staging mailserver, because port 25 can only be bound once per IP.

| File | Purpose |
|---|---|
| `Dockerfile` | `FROM docker-mailserver:17.0`, nothing baked in |
| `deploy/production/values.yaml` | settings (environment variables), applied on every deploy |
| `.github/workflows/ci.yml` | PR: image must build. Release tag `vX.Y.Z` on `main`: build and deploy to production |

Not in this repo: mailboxes, aliases, passwords and DKIM keys. They live in
`/opt/voidmails/mail/config` on the server (back it up). Hostname, TLS and ports are in
`ci-blueprints/servers/docker-compose.yml`.

## Release

1. Change `Dockerfile` or `values.yaml` in a PR into `dev`, merge, then PR `dev` → `main`.
2. GitHub → Releases → new release with tag `vX.Y.Z` on `main` (next free version).
3. Approve the deploy in the run. If the mailserver does not become healthy, the server rolls back
   to the previous version automatically.

Updating docker-mailserver to a newer 17.0.x only needs a new release (the image is rebuilt).
A new major version (18) means changing the `FROM` line after reading its changelog.

## Mailboxes and aliases (on the server, as root)

```bash
docker exec -it voidmails-production-mailserver-1 setup email add name@voidmails.com
docker exec -it voidmails-production-mailserver-1 setup email update name@voidmails.com
docker exec -it voidmails-production-mailserver-1 setup email del name@voidmails.com
docker exec -it voidmails-production-mailserver-1 setup email list
docker exec -it voidmails-production-mailserver-1 setup alias add info@voidmails.com name@voidmails.com
```

First start, DKIM and DNS: see `servers/SETUP.md` §11 in ci-blueprints.

## Mail client settings

| | Server | Port | Security |
|---|---|---|---|
| Incoming (IMAP) | `mail.voidmails.com` | 993 | SSL/TLS |
| Outgoing (SMTP) | `mail.voidmails.com` | 465 | SSL/TLS (or 587 with STARTTLS) |
| Username | the full address, e.g. `name@voidmails.com` | | |
