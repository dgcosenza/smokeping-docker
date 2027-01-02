# SmokePing - Hardened Debian 13 (trixie-slim) Container Image

[![Daily CI](https://github.com/dgcosenza/smokeping-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/smokeping-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/smokeping-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/smokeping-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/smokeping-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/smokeping-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/smokeping-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/smokeping-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/smokeping-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/smokeping-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/smokeping-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/smokeping-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17235/badge)](https://www.bestpractices.dev/projects/17235)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fsmokeping%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/smokeping-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fsmokeping%2Fsupply-chain.json)](https://github.com/dgcosenza/smokeping-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fsmokeping%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/smokeping-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/smokeping-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/smokeping-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/smokeping-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/smokeping-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/smokeping-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/smokeping-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/smokeping-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/smokeping-docker?label=version&logo=github)](https://github.com/dgcosenza/smokeping-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/smokeping-docker?label=released&logo=github)](https://github.com/dgcosenza/smokeping-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/smokeping-docker?logo=github)](https://github.com/dgcosenza/smokeping-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/smokeping?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/smokeping)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/smokeping/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/smokeping)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/smokeping-docker/pkgs/container/smokeping)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/smokeping-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-GPL--2.0--or--later-green?logo=opensourceinitiative&logoColor=white)](https://github.com/oetiker/SmokePing/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/smokeping-docker?logo=github)](https://github.com/dgcosenza/smokeping-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Networking, DNS & VPN):** Network latency, packet loss, and jitter monitor that continuously probes hosts and graphs ISP or LAN stability over time.

A hardened multi-arch **SmokePing** network latency monitoring and RRD graphing container built on **Debian 13 (`trixie-slim`)** with `fping`, `rrdtool`, `fcgiwrap`, and `nginx-light`. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/smokeping`](https://hub.docker.com/r/dgcosenza/smokeping)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/smokeping`](https://github.com/dgcosenza/smokeping-docker/pkgs/container/smokeping) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/smokeping`](https://gitlab.com/dgcosenza/containers/container_registry/13089932) (identical signed digest)
- **Source Repository:** [`dgcosenza/smokeping-docker`](https://github.com/dgcosenza/smokeping-docker)

## Overview

`dgcosenza/smokeping` is a drop-in, zero-fixable-CVE replacement for `lscr.io/linuxserver/smokeping`. It runs `smokeping` with `fping` and `dnsutils` probes, serves the web UI on port `8080` through `nginx-light` + `fcgiwrap` (replacing heavyweight Apache2), persists configuration in `/config` and RRD databases in `/data`, and validates live CGI rendering in its `HEALTHCHECK`.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| SmokePing | `2.8.2` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 73.4 MB, arm64: 239.7 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/smokeping@sha256:bc1b4d2cb8bddfb63f91298a12086b0fd762c4682622e789c3caf99a90ffbce8` |
| GHCR mirror | `ghcr.io/dgcosenza/smokeping@sha256:bc1b4d2cb8bddfb63f91298a12086b0fd762c4682622e789c3caf99a90ffbce8` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/smokeping@sha256:bc1b4d2cb8bddfb63f91298a12086b0fd762c4682622e789c3caf99a90ffbce8` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (44 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/smokeping`), **GHCR** (`ghcr.io/dgcosenza/smokeping`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/smokeping`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `2.8.2`) | Moving | Latest verified build for that upstream release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

Pin production deployments by immutable digest: `dgcosenza/smokeping@sha256:<digest>` or `ghcr.io/dgcosenza/smokeping@sha256:<digest>`.

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Native x86_64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Native ARM64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` before `docker compose up -d`.

```bash
docker run -d --name smokeping --restart unless-stopped \
  --security-opt no-new-privileges:true \
  -p 127.0.0.1:8080:8080 \
  -v smokeping_config:/config \
  -v smokeping_data:/data \
  dgcosenza/smokeping:latest
```

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/smokeping-docker/blob/main/docker-compose.example.yml):

```yaml
services:
  smokeping:
    image: dgcosenza/smokeping:latest
    container_name: smokeping
    restart: unless-stopped
    security_opt:
      - no-new-privileges:true
    ports:
      - "127.0.0.1:8080:8080"
    environment:
      TZ: "Etc/UTC"
    volumes:
      - smokeping_config:/config
      - smokeping_data:/data

volumes:
  smokeping_config:
  smokeping_data:
```

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Etc/UTC` | Container timezone for RRD graphs. |
| `PORT` | `8080` | Internal HTTP port served by NGINX + FastCGI. |

**Ports:** `8080/tcp` (SmokePing WebUI). **Volumes:** `/config` (`config.d/Targets`, `Probes`, `Alerts`), `/data` (RRD files). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
  CMD ["/usr/local/bin/smokeping-healthcheck"]
```

Queries `http://127.0.0.1:8080/smokeping/smokeping.cgi` and verifies HTTP `200` with rendered `SmokePing` HTML output.

## Upgrade / Migration from `linuxserver/smokeping`

1. Mount existing `/config` and `/data` volumes.
2. Map host port to `8080/tcp` (instead of Apache port `80`).

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/smokeping-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/smokeping:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/smokeping:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/smokeping:latest)

gh attestation verify oci://ghcr.io/dgcosenza/smokeping:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated in CI by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Hardened runtime:** Runs under `tini` PID 1 with least-privilege capabilities and `no-new-privileges:true`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/smokeping-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/smokeping:local .
./tests/smoke.sh dgcosenza/smokeping:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/smokeping-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:21 UTC** with `--no-cache`: refreshes the `debian:13.8-slim` digest and OS security patches, runs smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`, publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry, creates a signed GitHub Release, syncs docs & Docker Hub overview, and manages a single `ci-failure` issue.

## Design Decisions

- **`nginx-light` + `fcgiwrap` instead of Apache2:** Cuts image size and attack surface while keeping full SmokePing CGI functionality.
- **`smokeping --check` pre-flight:** Validates configuration syntax before starting the polling daemon.

## License

Packaging, scripts, workflows, and documentation (`packaging: MIT`, `upstream: GPL-2.0-or-later`) are licensed under the [MIT License](https://github.com/dgcosenza/smokeping-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**. Third-party upstream notices: [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/smokeping-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream project: [oetiker/SmokePing](https://github.com/oetiker/SmokePing).
