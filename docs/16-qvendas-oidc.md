# 16. Comunicação QVendas ⇄ Keycloak

[Índice](../README.md) · [Anterior](15-observabilidade.md) · [Próximo](17-operacao.md)

## Autenticação sem compartilhar banco

```mermaid
sequenceDiagram
 participant U as Navegador
 participant V as Vue QVendas
 participant K as auth.qvendas.com.br
 participant A as API Go
 U->>V: Abrir aplicação
 V->>K: Authorization Code + PKCE
 K-->>V: Authorization code
 V->>K: Trocar code por tokens
 V->>A: Bearer access_token
 A->>K: JWKS / discovery (cache)
 A-->>V: Resposta autorizada
```

| Item | Exemplo |
|---|---|
| Issuer | `https://auth.qvendas.com.br/realms/qvendas` |
| Discovery | `/realms/qvendas/.well-known/openid-configuration` |
| SPA | Client público + PKCE, sem client secret no navegador |
| Redirect URI | URL exata do callback no frontend QVendas |
| Web origins | Origem exata do frontend |
| API Go | Validar JWKS, expiração, `iss`, `aud` e roles |

Para múltiplos VPS, a API Go pode buscar discovery/JWKS via HTTPS público com TLS confiável, ou via transporte privado mantendo o mesmo `issuer`. Não mudar o emissor retornado nos tokens.

```bash
curl -fsS https://auth.qvendas.com.br/realms/qvendas/.well-known/openid-configuration
```

O teste real exige login, callback, renovação/logout, negação de usuário sem role, TLS e sincronização de relógio.
