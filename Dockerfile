# Voidmails mailserver: docker-mailserver, pinned to a minor version. Every release of this repo
# rebuilds on the newest 17.0.x (security updates); our own image tag (X.Y.Z) never changes.
# Mailboxes, aliases and DKIM keys are not baked in: they live in /opt/voidmails/mail/config on
# the server. Settings come from deploy/production/values.yaml.
FROM ghcr.io/docker-mailserver/docker-mailserver:17.0

# Traefik's certificate store is mounted read-only at /traefik-acme (ci-blueprints compose).
# docker-mailserver reads /etc/letsencrypt/acme.json and extracts the certificate next to it into
# /etc/letsencrypt/live, so only the file is linked and the directory stays writable.
RUN mkdir -p /etc/letsencrypt && ln -sf /traefik-acme/acme.json /etc/letsencrypt/acme.json

LABEL org.opencontainers.image.title="voidmails-mailserver" \
      org.opencontainers.image.description="docker-mailserver for voidmails.com"
