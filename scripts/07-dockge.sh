#!/usr/bin/env bash
set -euo pipefail
# Execute individualmente após ler o capítulo correspondente.
BASE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
ADMIN=${ADMIN:-glesio}
cd /opt/dockge
[[ ! -e compose.yaml ]] || { echo 'Compose existente: revise manualmente.'; exit 1; }
cp "$BASE/compose/dockge/compose.yaml" .
docker compose config
docker compose pull
docker compose up -d
docker compose ps
