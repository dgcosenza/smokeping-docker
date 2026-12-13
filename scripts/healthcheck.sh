#!/usr/bin/env bash
set -euo pipefail
PORT="${HC_PORT:-8080}"
curl -fsS --max-time 5 "http://127.0.0.1:${PORT}/smokeping/smokeping.cgi" | grep "SmokePing" >/dev/null
