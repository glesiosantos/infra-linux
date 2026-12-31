# 11. Rede privada entre os servidores

[Índice](../README.md) · [Anterior](10-arquitetura-admin.md) · [Próximo](12-traefik-privado.md)

## Por que usar Tailscale?
Um único Grafana/Prometheus pode monitorar 2–3 VPS; exporters remotos precisam ser alcançados por uma rede privada, em vez de expostos na internet.

```mermaid
flowchart TB
  VPN((Tailscale))
  Notebook --- VPN
  Infra[Infra: Keycloak / Grafana / Prometheus] --- VPN
  QVendas[Servidor QVendas + exporters] --- VPN
  Qualmed[Servidor Qualmed + exporters] --- VPN
```

Instale seguindo a [documentação oficial Linux](https://tailscale.com/kb/1031/install-linux). Autentique os nós sem registrar auth keys no repositório.

```bash
sudo tailscale status
tailscale ip -4
sudo ss -lntup
```

Atribuições de IP são gerenciadas pelo Tailscale: `100.64.0.10` é apenas exemplo. Configure ACLs/Grants permitindo que o Prometheus alcance apenas exporters e os administradores alcancem os consoles.

**Não feche SSH público antes de validar SSH via VPN e o console do provedor.** Containers com `ports: "0.0.0.0:..." ` podem contornar regras simples do UFW. Prefira bind `127.0.0.1`, nenhuma publicação para bancos e testes externos.
