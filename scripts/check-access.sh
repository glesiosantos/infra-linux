#!/usr/bin/env bash
set -euo pipefail
HOST="${1:-auth.qvendas.com.br}"
BASE="https://${HOST}"
echo "Discovery OIDC:"
curl -fsS --max-time 15 "${BASE}/realms/qvendas/.well-known/openid-configuration" || true
echo
echo "Caminhos que devem ficar privados (esperado HTTP 403/404):"
for path in /admin/ /realms/master/ /metrics /health; do
  code=$(curl -sS --max-time 15 -o /dev/null -w '%{http_code}' "${BASE}${path}" || true)
  echo "${path} => HTTP ${code}"
done
echo "Teste também do lado de fora da VPN e as portas públicas do host."
