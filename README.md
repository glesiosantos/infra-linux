# Infra Linux — WeBoot | QVendas

Manual didático e operacional para **Ubuntu Server, Dockge, Traefik, Keycloak, PostgreSQL, Grafana e Prometheus**, com uma rede privada de gerenciamento.

> [!IMPORTANT]
> Este repositório contém **modelos de configuração** e procedimentos; não comprova que esses componentes estejam implantados. **Não execute as stacks sobre instalações existentes sem inventário, backup e revisão.** Não versione senhas, tokens, certificados, dumps ou endereços privados reais.

## Visão da arquitetura

```mermaid
flowchart TB
  Browser[Usuário QVendas] -->|HTTPS 443 /realms/qvendas| Traefik
  QAPI[API Go QVendas] -->|HTTPS Discovery/JWKS| Traefik
  Traefik --> Keycloak
  Keycloak --> PG[(PostgreSQL sem porta publicada)]
  Admin[Operador VPN / SSH] --> Dockge
  Admin --> Console[Console Keycloak privado]
  Admin --> Dashboard[Painel Traefik privado]
  Admin --> Grafana
  Grafana --> Prometheus
  Prometheus -->|Tailscale| Exporters[Exporters em 2–3 servidores]
```

**Acesso público:** somente HTTPS necessário ao login no realm `qvendas`. **Acesso privado:** console e API administrativa do Keycloak, Dockge, dashboard Traefik, Grafana, Prometheus, exporters, PostgreSQL. A porta 80 pode ser usada para ACME HTTP-01.

## Volume 01 — Base Ubuntu (documentação já existente)

[01 Ubuntu](docs/01-ubuntu-usuario.md) · [02 SSH](docs/02-ssh.md) · [03 UFW](docs/03-ufw.md) · [04 Fail2ban](docs/04-fail2ban.md) · [05 Docker](docs/05-docker.md) · [06 Diretórios](docs/06-diretorios.md) · [07 Dockge](docs/07-dockge.md) · [08 Primeira stack](docs/08-primeira-stack.md) · [09 Manutenção](docs/09-manutencao.md)

## Volume 02 — Infraestrutura administrativa e autenticação

| Capítulo | Objetivo |
|---|---|
| [10 — Arquitetura](docs/10-arquitetura-admin.md) | Definir fronteiras públicas/privadas |
| [11 — Rede privada](docs/11-rede-privada.md) | VPN entre servidores e acesso SSH |
| [12 — Traefik](docs/12-traefik-privado.md) | HTTPS, roteamento e dashboard interno |
| [13 — PostgreSQL](docs/13-postgresql.md) | Banco persistente sem exposição |
| [14 — Keycloak](docs/14-keycloak.md) | Realm público e console privado |
| [15 — Observabilidade](docs/15-observabilidade.md) | Grafana, Prometheus e exporters |
| [16 — QVendas + OIDC](docs/16-qvendas-oidc.md) | Login, JWT e integração Go/Vue |
| [17 — Backups e operação](docs/17-operacao.md) | Procedimentos de manutenção |
| [18 — Testes e segurança](docs/18-validacao.md) | Checklist de aceitação |
| [19 — Glossário](docs/19-glossario.md) | Termos explicados |

**Arquivos exemplificativos:** [examples/admin](examples/admin/README.md) · [Verificação de rotas](scripts/check-access.sh).

### Etapas operacionais

1. Inventariar stacks e fazer backup.
2. Configurar VPN e regras de acesso privadas.
3. Revisar Traefik existente, mantendo painel fora da internet.
4. Implantar PostgreSQL e Keycloak apenas após revisar volumes, versão e segredos.
5. Validar `https://auth.qvendas.com.br/realms/qvendas/.well-known/openid-configuration` e verificar `issuer`.
6. Negar `/admin`, `/realms/master`, `/metrics` no plano público.
7. Instalar Prometheus/Grafana uma vez no servidor de infraestrutura e exporters nos demais.
8. Testar restauração, falhas e acesso externo negativo.

## Referências

- [Keycloak reverse proxy](https://www.keycloak.org/server/reverseproxy)
- [Keycloak hostname](https://www.keycloak.org/server/hostname)
- [Traefik Docker](https://doc.traefik.io/traefik/reference/install-configuration/providers/docker/)
- [Grafana Docker](https://grafana.com/docs/grafana/latest/setup-grafana/installation/docker/)
- [Prometheus](https://prometheus.io/docs/prometheus/latest/configuration/configuration/)
- [Tailscale](https://tailscale.com/kb/1018/acls)
