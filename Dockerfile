FROM caddy:2.11.9-builder AS builder

# Install gcc, build tools & brotli
RUN apk --no-cache update && apk add --no-cache brotli-dev gcc musl-dev

RUN CGO_ENABLED=1 xcaddy build \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/hslatman/caddy-crowdsec-bouncer@v0.15.2 \
    --with github.com/dunglas/caddy-cbrotli@v1.0.1 \
    --with github.com/mholt/caddy-l4@v0.1.3

FROM caddy:2.11.9

# Install brotli
RUN apk --no-cache update && apk add --no-cache brotli-libs

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
