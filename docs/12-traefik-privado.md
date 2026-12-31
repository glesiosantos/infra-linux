# 12. Traefik: HTTPS público, dashboard interno

[Índice](../README.md) · [Anterior](11-rede-privada.md) · [Próximo](13-postgresql.md)

## Contexto
Traefik é um reverse proxy. O `Docker provider` encontra aplicações pelas labels; `exposedByDefault: false` impede publicação não intencional.

Veja [Compose](../examples/admin/traefik/compose.yaml), [configuração estática](../examples/admin/traefik/traefik.yaml) e [router local do dashboard](../examples/admin/traefik/dynamic/dashboard.yaml). Esses arquivos são **modelos**, não comandos para substituir sua stack operacional.

```mermaid
flowchart LR
  Web[Internet :443] --> Traefik -->|somente caminhos permitidos| Keycloak
  SSH[Operador SSH] -->|tunel :8080| Dash[Dashboard localhost]
```

### Preparar rede e certificado

```bash
docker network inspect proxy >/dev/null 2>&1 || docker network create proxy
# No diretório real da stack:
mkdir -p letsencrypt
touch letsencrypt/acme.json
chmod 600 letsencrypt/acme.json
docker compose config
```

O DNS de `auth.qvendas.com.br` deve resolver ao IP correto; para ACME HTTP-01 a porta 80 deve estar acessível externamente. Se usar proxy Cloudflare, valide challenge ou adote DNS-01 com token restrito guardado fora do Git.

### Dashboard por túnel SSH

```bash
ssh -N -L 8080:127.0.0.1:8080 usuario@SEU_SERVIDOR
```

Abrir `http://localhost:8080/dashboard/` no notebook. `api.insecure: false` permanece desabilitado; o router para `api@internal` usa entrypoint local. Nunca publique a porta de administração.

### Segurança adicional
Mesmo com `/var/run/docker.sock:ro`, acesso à API Docker continua poderoso. Em etapa posterior avaliar socket proxy com permissões limitadas. Evitar regra Traefik genérica `Host(auth.qvendas.com.br)` que permita alcançar `/admin`.
