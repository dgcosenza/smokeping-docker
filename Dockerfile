# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG SMOKEPING_VERSION=2.8.2

FROM ${DEBIAN_BASE} AS runtime-root

ARG SMOKEPING_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/smokeping-docker"
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get -y upgrade \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        dnsutils \
        fcgiwrap \
        fping \
        librrds-perl \
        nginx-light \
        procps \
        rrdtool \
        smokeping \
        spawn-fcgi \
        tini \
        tzdata \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && sed -i 's/^syslogfacility/#syslogfacility/' /etc/smokeping/config.d/General \
    && cp -a /etc/smokeping /defaults-smokeping \
    && mkdir -p /config /data /run/smokeping /var/cache/smokeping/images /var/lib/smokeping/__cgi /var/log/nginx /var/lib/nginx \
    && chown -R smokeping:www-data /config /data /run/smokeping /var/cache/smokeping /var/lib/smokeping

COPY defaults/nginx.conf /etc/nginx/nginx.conf
COPY --chmod=0755 scripts/entrypoint.sh /usr/local/bin/smokeping-entrypoint
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/smokeping-healthcheck

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG SMOKEPING_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/smokeping-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

ENV TZ=Etc/UTC \
    PORT=8080

VOLUME ["/config", "/data"]
EXPOSE 8080/tcp

HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
    CMD ["/usr/local/bin/smokeping-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/smokeping-entrypoint"]

LABEL org.opencontainers.image.title="SmokePing Network Latency Monitor (Debian 13)" \
      org.opencontainers.image.description="Hardened multi-arch SmokePing network latency grapher on Debian 13 (trixie-slim) with fping, RRDtool, fcgiwrap, and NGINX, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/smokeping" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${SMOKEPING_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="GPL-2.0-or-later AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.smokeping.upstream_version="${SMOKEPING_VERSION}"
