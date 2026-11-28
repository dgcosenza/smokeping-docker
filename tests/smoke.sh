#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="smokeping-smoke-$$"
VOL_CFG="smokeping-cfg-$$"
VOL_DAT="smokeping-dat-$$"

cleanup() {
  docker rm -f "$CTR" >/dev/null 2>&1 || true
  docker volume rm -f "$VOL_CFG" "$VOL_DAT" >/dev/null 2>&1 || true
}
trap cleanup EXIT

VER="$(docker run --rm "$IMAGE" smokeping --version)"
echo "SmokePing version: ${VER}"
printf '%s' "$VER" | grep -qE '^2\.'

docker volume create "$VOL_CFG" >/dev/null
docker volume create "$VOL_DAT" >/dev/null

docker run -d --name "$CTR" \
  --security-opt no-new-privileges:true \
  -v "${VOL_CFG}:/config" \
  -v "${VOL_DAT}:/data" \
  "$IMAGE" >/dev/null

for _ in $(seq 1 40); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

docker exec "$CTR" curl -fsS http://127.0.0.1:8080/smokeping/smokeping.cgi | grep -q "SmokePing Latency Page"

if docker exec -e HC_PORT=59999 "$CTR" /usr/local/bin/smokeping-healthcheck; then
  echo "ERROR: healthcheck passed on closed port!" >&2
  exit 1
fi
echo "==> SmokePing smoke test PASSED."
