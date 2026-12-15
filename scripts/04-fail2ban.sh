#!/usr/bin/env bash
set -euo pipefail
# Execute individualmente após ler o capítulo correspondente.
BASE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
ADMIN=${ADMIN:-glesio}
PORT=${1:-22}
sudo ufw status | grep -q 'Status: active' || { echo 'Ative UFW primeiro (locale inglês).'; exit 1; }
sudo apt install -y fail2ban python3-systemd
DEST=/etc/fail2ban/jail.d/sshd.local
sudo test ! -e "$DEST" || { echo 'Configuração existente: edite manualmente.'; exit 1; }
sed "s/^port = 22$/port = $PORT/" "$BASE/config/sshd.local" | sudo tee "$DEST" >/dev/null
sudo fail2ban-client -t
sudo systemctl enable --now fail2ban
sudo systemctl restart fail2ban
sudo fail2ban-client status sshd
