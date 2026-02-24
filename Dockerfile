# syntax=docker/dockerfile:1
FROM caddy:2.11.1-builder as builder
RUN xcaddy build \
  --with github.com/caddy-dns/ovh

FROM caddy:2.11.1
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
