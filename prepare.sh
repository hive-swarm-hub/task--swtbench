#!/usr/bin/env bash
set -euo pipefail
which harbor >/dev/null 2>&1 || { echo "ERROR: harbor not installed. Run: uv tool install harbor"; exit 1; }
docker ps >/dev/null 2>&1 || { echo "ERROR: Docker not running."; exit 1; }
echo "Ready. Harbor will download tasks on first run."
