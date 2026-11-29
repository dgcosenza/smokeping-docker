# Changelog

All notable changes to this image are documented in this file.
Maintainer: **Daniel G. Cosenza from FNX Labs**.

<!-- changelog:auto -->

## [2.8.2] — 2026-11-29

### Automated Daily Build
- Verified components: SmokePing `2.8.2`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (39 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/smokeping@sha256:a8b87aea29c015d7072f8a50e4657f53d0806790d4184b3b3bbacf060250bb72` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
---

## [2.8.2] — 2026-11-28

### Automated Daily Build
- Verified components: SmokePing `2.8.2`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (39 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/smokeping@sha256:b89db5d03edadf0961fc50ca605a64d58d86a39a065be18ac1aad6fb8bdd328a` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [2.8.2] — 2026-11-28

### Added
- Initial hardened multi-arch (`linux/amd64`, `linux/arm64`) Debian 13 (`trixie-slim`) SmokePing `2.8.2` image with `fping`, `rrdtool`, `nginx-light`, `fcgiwrap`, live CGI `HEALTHCHECK`, Cosign OIDC signing, SPDX/CycloneDX SBOMs, and SLSA Build L3 provenance.
