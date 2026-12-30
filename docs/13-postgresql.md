# 13. PostgreSQL privado para Keycloak

[Índice](../README.md) · [Anterior](12-traefik-privado.md) · [Próximo](14-keycloak.md)

Banco de autenticação fica em rede Docker isolada e **não publica 5432**. [Compose de referência](../examples/admin/postgresql/compose.yaml).

```mermaid
flowchart LR
  K[Keycloak] -->|auth_db:5432| P[(PostgreSQL)]
  I[Internet] -. bloqueado .-> P
```

### Criar redes compartilhadas

```bash
docker network inspect auth_db >/dev/null 2>&1 || docker network create --internal auth_db
docker network inspect proxy >/dev/null 2>&1 || docker network create proxy
```

A rede interna limita saída roteada; federação e serviços externos podem exigir uma segunda rede controlada para Keycloak.

### Segredos e persistência
Copie `.env.example` para um `.env` privado dentro da stack real e gere senha forte. Nunca comite `.env`, dumps ou volumes. Use versão major explícita do PostgreSQL e planeje atualizações de major com `pg_upgrade` ou dump/restore.

### Backup lógico de exemplo
Executar no diretório **real** do Compose e após preparar diretório protegido:

```bash
mkdir -p /opt/backups/keycloak
chmod 700 /opt/backups/keycloak
docker compose exec -T postgres pg_dump -U keycloak -d keycloak -Fc > "/opt/backups/keycloak/keycloak-$(date +%F).dump"
chmod 600 /opt/backups/keycloak/*.dump
```

Testar restauração em banco isolado. Backup local não basta: armazenar cópia externa criptografada, retenção e, se necessário, WAL/PITR.
