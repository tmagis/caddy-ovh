# syntax=docker/dockerfile:1
FROM caddy:2.11-builder as builder
RUN xcaddy build \
  --with github.com/caddy-dns/ovh

FROM caddy:2.11
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
