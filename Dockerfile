# Voidmails mailserver: docker-mailserver, pinned to a minor version. Every release of this repo
# rebuilds on the newest 17.0.x (security updates); our own image tag (X.Y.Z) never changes.
# Mailboxes, aliases and DKIM keys are not baked in: they live in /opt/voidmails/mail/config on
# the server. Settings come from deploy/production/values.yaml.
FROM ghcr.io/docker-mailserver/docker-mailserver:17.0

LABEL org.opencontainers.image.title="voidmails-mailserver" \
      org.opencontainers.image.description="docker-mailserver for voidmails.com"
