#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PVE_HOST="${PVE_HOST:-{{PVE_HOST}}}"
scp "${SCRIPT_DIR}/../docs/AGENT.md" "root@${PVE_HOST}:/root/AGENT.md"
