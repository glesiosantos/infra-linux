# 14. Keycloak: OIDC público e administração privada

[Índice](../README.md) · [Anterior](13-postgresql.md) · [Próximo](15-observabilidade.md)

## Regra de publicação
O domínio público **auth.qvendas.com.br** deve permitir apenas as rotas necessárias ao realm `qvendas`. **Não publicar** `/admin`, `/realms/master`, `/metrics` e `/health`. Veja [referência oficial](https://www.keycloak.org/server/reverseproxy).

```mermaid
flowchart LR
  Vue[QVendas Vue] -->|Code + PKCE| Traefik
  API[Go API] -->|Discovery / JWKS HTTPS| Traefik
  Traefik -->|somente OIDC qvendas| KC[Keycloak]
  Operador[VPN/SSH] -->|Rota administrativa separada| KC
  KC --> DB[(PostgreSQL)]
```

[Compose de referência](../examples/admin/keycloak/compose.yaml) com roteamento público explícito de `/realms/qvendas`, `/resources/` e `/.well-known/`. Reavalie os caminhos após testar login, Account Console, logout, federação e a versão real do Keycloak.

`KC_HOSTNAME=https://auth.qvendas.com.br` define o emissor canônico. `KC_HOSTNAME_ADMIN` **não bloqueia o console**; só configure se houver um hostname privado com DNS, TLS e reverse proxy administrativo funcionando. O Compose publicado é propositalmente **incompleto para administração**: não publica rota admin até essa camada existir e ser validada.

### Clientes recomendados
- `qvendas-admin`: Vue SPA com Authorization Code + PKCE S256, redirects e Web Origins exatos.
- `qvendas-estabelecimentos`: client próprio.
- API Go: valida `iss`, assinatura JWKS, `aud`, expiração, permissões; sem credencial admin para validação de tokens.
- Service account administrativa, se houver, com privilégios mínimos **somente no backend**.

### Verificação
```bash
curl -fsS https://auth.qvendas.com.br/realms/qvendas/.well-known/openid-configuration
curl -i https://auth.qvendas.com.br/admin/
curl -i https://auth.qvendas.com.br/realms/master/
```
O primeiro deve devolver discovery válido com issuer correto **após implantação**; os demais devem resultar 404/403 publicamente. Verificar também a partir de uma rede externa.

### Bootstrap
Criar administrador inicial através de método privado seguro; depois estabelecer usuário nominal com MFA e guardar recovery codes fora do Git. Não versionar a senha bootstrap. Não usar essa stack de exemplo para substituir uma instalação existente sem revisar os volumes, migrações e versões.
