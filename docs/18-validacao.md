# 18. Verificação de disponibilidade e isolamento

[Índice](../README.md) · [Anterior](17-operacao.md) · [Glossário](19-glossario.md)

Testar com **uma máquina fora da VPN** e depois dentro dela; não compartilhar logs com cookies, tokens, IPs ou headers sensíveis.

| Teste externo | Esperado depois da implantação |
|---|---|
| `/realms/qvendas/.well-known/openid-configuration` | HTTP 200, JSON com issuer correto |
| `/admin/` | 403/404 |
| `/realms/master/` | 403/404 |
| `/metrics` e `/health` | 403/404 |
| IP público portas 5432, 5001, 3000, 9090, 9100 | Sem acesso |
| HTTPS | Cadeia TLS válida e hostname correspondente |
| Login QVendas | Callback, PKCE, emissão/validação de tokens funcionando |

Dentro da VPN, validar conectividade ao PostgreSQL **somente pelos clientes autorizados**, dashboards internos, consulta do Prometheus e acesso via SSH. Testar parada de um exporter e recuperação após restart.

```bash
bash scripts/check-access.sh auth.qvendas.com.br
```

O script é diagnóstico básico, não uma auditoria de segurança completa.
