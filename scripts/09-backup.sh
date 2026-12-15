#!/usr/bin/env bash
set -euo pipefail
# Execute individualmente após ler o capítulo correspondente.
BASE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
ADMIN=${ADMIN:-glesio}
cd /opt/dockge
docker compose stop
trap 'docker compose start' EXIT
sudo sh -c 'umask 077; tar -czf /opt/backups/dockge-$(date +%F-%H%M%S).tar.gz -C /opt dockge stacks'
