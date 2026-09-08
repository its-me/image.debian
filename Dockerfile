ARG SUITE=stable
ARG FLAVOR_SUFFIX=
FROM debian:${SUITE}${FLAVOR_SUFFIX}

ARG SUITE
ARG FLAVOR_SUFFIX
ARG VERSION
LABEL org.opencontainers.image.version=$VERSION
LABEL org.opencontainers.image.source=https://github.com/its-me/image.debian
LABEL org.opencontainers.image.title="debian"
LABEL org.opencontainers.image.description="Minimal debian:${SUITE}${FLAVOR_SUFFIX} image with ca-certificates installed"
LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.authors="Sergey Kanafyev <sergeykanafyev@gmail.com>"

# oldoldstable (bullseye) is past Debian's LTS window: its security pocket's
# Release file has permanently expired and packages are being purged from
# its pool, while the main pocket stays intact (frozen but consistent). Drop
# the dead -security source so builds keep publishing at the last known
# state instead of failing on either the expired Release or missing pool files.
RUN if [ "$SUITE" = "oldoldstable" ]; then \
        sed -i '/-security/d' /etc/apt/sources.list; \
    fi && \
    apt-get update && \
    apt-get upgrade -y && apt-get install -y --no-install-recommends \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*
