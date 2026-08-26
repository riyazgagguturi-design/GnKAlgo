#!/usr/bin/env bash
# Resolve the gnkalgo_Dev checkout used by Cloud Agents.
set -euo pipefail

resolve_gnkalgo_dev() {
  if [[ -n "${GNKALGO_DEV_ROOT:-}" && -f "$GNKALGO_DEV_ROOT/scripts/cloud-agent-install.sh" ]]; then
    printf '%s\n' "$GNKALGO_DEV_ROOT"
    return 0
  fi

  local script_dir
  script_dir="$(cd "$(dirname "${BASH_SOURCE[1]:-${BASH_SOURCE[0]}}")" && pwd)"
  local candidate
  for candidate in \
    "$script_dir/../../gnkalgo_Dev" \
    "/agent/repos/gnkalgo_Dev" \
    "$script_dir/../gnkalgo_Dev"; do
    if [[ -f "$candidate/scripts/cloud-agent-install.sh" ]]; then
      printf '%s\n' "$(cd "$candidate" && pwd)"
      return 0
    fi
  done

  echo "gnkalgo_Dev repository not found. Set GNKALGO_DEV_ROOT." >&2
  return 1
}

GNKALGO_DEV_ROOT="$(resolve_gnkalgo_dev)"
cd "$GNKALGO_DEV_ROOT"
