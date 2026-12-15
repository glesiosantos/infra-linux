#!/usr/bin/env bash
set -euo pipefail
# Execute individualmente após ler o capítulo correspondente.
BASE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
ADMIN=${ADMIN:-glesio}
PORT=${1:-22}
sudo ss -lntp
read -rp "Confirma porta SSH $PORT e acesso ao console? [s/N] " answer
[[ $answer == s ]] || exit 1
sudo apt install -y ufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow "$PORT/tcp" comment SSH
sudo ufw enable
sudo ufw status verbose
