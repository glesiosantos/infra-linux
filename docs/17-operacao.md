# 17. Operação e recuperação

[Índice](../README.md) · [Anterior](16-qvendas-oidc.md) · [Próximo](18-validacao.md)

## Antes de atualizar
Inventário → backup comprovável → teste de restauração → janela de manutenção → atualização de uma stack → smoke tests → rollback planejado.

| Recurso | O que guardar | Cuidados |
|---|---|---|
| PostgreSQL | Dumps consistentes + PITR quando necessário | Cópias criptografadas fora do VPS |
| Keycloak | Banco + realm exports revisados | Nunca salvar senhas |
| Traefik | Configuração + `acme.json` | Certificado/chaves são segredos |
| Grafana | Volume + dashboards provisionados | API keys fora do Git |
| Prometheus | Configuração/retention | Métricas podem ser reconstruídas |

```bash
docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'
docker network ls
sudo ss -lntup
sudo ufw status verbose
sudo fail2ban-client status sshd
sudo tailscale status
```

### Diagnóstico
- `502`: verificar rede Docker, nome do serviço, porta interna e logs Traefik.
- `invalid issuer`: hostname público não corresponde ao `iss`.
- `invalid_redirect_uri`: URI registrada não corresponde ao callback.
- Certificados: verificar DNS, desafio ACME, relógio, logs.
- Prometheus `up=0`: VPN, ACL, exporter e porta.
- Painel público indevido: desligar router genérico e testar de fora.

**Restauração** deve ser exercitada em ambiente isolado; backup no mesmo disco não é suficiente.
