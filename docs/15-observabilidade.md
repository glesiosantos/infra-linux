# 15. Monitoramento centralizado

[Índice](../README.md) · [Anterior](14-keycloak.md) · [Próximo](16-qvendas-oidc.md)

**Não é necessário instalar Grafana em cada VPS.** Grafana visualiza; Prometheus coleta/guarda; exporters fornecem métricas nos hosts remotos.

```mermaid
flowchart TB
  G[Grafana privado] --> P[Prometheus privado]
  P -->|Tailscale| N1[Node Exporter Infra]
  P -->|Tailscale| N2[Node Exporter QVendas]
  P -->|Tailscale| N3[Node Exporter Qualmed]
```

| Ferramenta | Infra | QVendas | Qualmed |
|---|---|---|---|
| Grafana | Sim | Não | Não |
| Prometheus | Sim | Não | Não |
| Node Exporter | Sim | Sim | Sim |
| PostgreSQL Exporter | Se houver banco | Se houver banco | Se houver banco |

Modelos: [Compose](../examples/admin/monitoring/compose.yaml), [prometheus.yml](../examples/admin/monitoring/prometheus.yml) e [Grafana datasource](../examples/admin/monitoring/grafana-provisioning.yml).

Os exemplos vinculam 3000/9090 a **127.0.0.1**. Abra por SSH:

```bash
ssh -N -L 3000:127.0.0.1:3000 usuario@SEU_SERVIDOR
# navegador: http://localhost:3000
```

Use `http://prometheus:9090` como datasource Docker, não localhost dentro do Grafana. Antes de subir Prometheus, substitua os alvos `IP_TAILSCALE_...` pelos endereços privados reais e configure ACLs. Comece com scrape `30s` e retenção `15d`, ajustando disco e cardinalidade. Adicione alertas para `up == 0`, disco e memória; teste sua entrega.
