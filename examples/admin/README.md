# Stacks ilustrativas do servidor administrativo

[Índice](../../README.md)

> [!WARNING]
> Não executar diretamente sobre o servidor atual: esses arquivos são **templates**, não retratam a configuração de produção. Reconciliar networks, versões, volumes, credenciais e dependências com Dockge existente.

| Pasta | Função | Exposição |
|---|---|---|
| [traefik](traefik/) | Proxy HTTPS | Somente 80/443 públicos; painel localhost |
| [postgresql](postgresql/) | Banco Keycloak | Sem ports |
| [keycloak](keycloak/) | Realm público qvendas | Apenas caminhos OIDC no Traefik |
| [monitoring](monitoring/) | Grafana + Prometheus | Portas em localhost |

Preparar networks, se ainda não existirem:

```bash
docker network inspect proxy >/dev/null 2>&1 || docker network create proxy
docker network inspect auth_db >/dev/null 2>&1 || docker network create --internal auth_db
```

Como `auth_db` é internal, o Keycloak deverá ter outra network para saída SMTP, federação ou serviços externos, conforme necessário. Não misturar containers de diferentes stacks em uma rede pública sem necessidade.

**Segredos:** cada pasta tem `.env.example` quando necessário. Gere `.env` local (ignorado pelo Git). Nunca envie o `.env` real.
