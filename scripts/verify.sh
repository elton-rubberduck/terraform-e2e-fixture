#!/usr/bin/env bash
set -euo pipefail

host="${1:?usage: verify.sh <host>}"

for bin in jq curl aws; do
  probe=$(cat <<SH
binary_path="\$(command -v \"${bin}\" || true)"
[ -n "\$binary_path" ] || { echo "missing_binary:${bin}"; exit 1; }
SH
)
  ssh "$host" "$probe"
done
