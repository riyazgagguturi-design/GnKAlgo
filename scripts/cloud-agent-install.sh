#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=resolve-gnkalgo-dev.sh
source "$SCRIPT_DIR/resolve-gnkalgo-dev.sh"
exec ./scripts/cloud-agent-install.sh
