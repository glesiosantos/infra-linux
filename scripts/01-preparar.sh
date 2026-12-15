#!/usr/bin/env bash
set -euo pipefail
# Execute individualmente após ler o capítulo correspondente.
BASE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
ADMIN=${ADMIN:-glesio}
sudo apt update
sudo apt upgrade
sudo apt install -y curl ca-certificates nano git ufw openssh-server
id "$ADMIN" >/dev/null 2>&1 || sudo adduser "$ADMIN"
sudo usermod -aG sudo "$ADMIN"
