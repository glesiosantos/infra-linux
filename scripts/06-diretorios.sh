#!/usr/bin/env bash
set -euo pipefail
# Execute individualmente após ler o capítulo correspondente.
BASE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
ADMIN=${ADMIN:-glesio}
id "$ADMIN"
for dir in /opt/dockge /opt/stacks /opt/backups; do
  if [[ ! -e $dir ]]; then sudo install -d -m 750 -o "$ADMIN" -g "$(id -gn "$ADMIN")" "$dir"; fi
done
