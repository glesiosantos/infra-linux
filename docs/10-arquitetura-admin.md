# 10. Arquitetura do servidor administrativo

[Índice](../README.md) · [Próximo](11-rede-privada.md)

## Objetivo
Isolar o plano de gerenciamento mantendo o OIDC do QVendas publicamente utilizável.

```mermaid
flowchart LR
  Internet -->|auth.qvendas.com.br:443| Traefik -->|OIDC qvendas| Keycloak
  Operador -->|VPN / SSH| Painéis[Dockge / Grafana / Keycloak Admin / Traefik Dashboard]
  Keycloak -->|Rede Docker| PostgreSQL
  Grafana --> Prometheus -->|Tailscale| Exporters
```

| Serviço | Internet | Administração |
|---|---|---|
| Traefik 80/443 | Sim | Dashboard apenas privado |
| Keycloak /realms/qvendas | Sim | Login público |
| Keycloak /admin e realm master | Não | VPN/SSH |
| PostgreSQL 5432 | Não | Rede Docker |
| Dockge 5001 | Não | SSH local |
| Grafana 3000 | Não | VPN/SSH |
| Prometheus/exporters | Não | VPN |

**Atenção:** o host `auth.qvendas.com.br` será o emissor público do realm QVendas. A API Go valida tokens por assinatura, `iss`, `aud`, expiração e permissões. Ela não precisa do banco interno do Keycloak.

Antes de mexer em produção, inventarie portas, redes, volumes, DNS, versão, certificado e backups; não copie segredos ao GitHub.

**Critério de aceite:** login OIDC funciona, console não responde publicamente, painéis administrativos continuam acessíveis pela VPN. 
