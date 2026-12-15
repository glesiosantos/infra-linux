# 8. Acesso e primeira stack

[Índice](../README.md) · [Próximo capítulo](09-manutencao.md)

## Contexto

O túnel SSH encaminha uma porta local sem publicar o painel na internet. Nginx valida o ciclo de implantação.

![Diagrama ilustrativo](../assets/primeira-stack.svg)

## Procedimento


No PowerShell do computador, abra um túnel SSH e mantenha o terminal aberto:

```powershell
ssh -N -L 5001:127.0.0.1:5001 glesio@IP_DO_SERVIDOR
```

Abra [http://localhost:5001](http://localhost:5001) e crie a conta administrativa com senha exclusiva.

```mermaid
flowchart LR
    A[Navegador localhost:5001] --> B[Túnel SSH]
    B --> C[Dockge 127.0.0.1:5001]
    C --> D[Docker Engine]
    D --> E[Stacks]
```

### Primeira stack Nginx

No painel, crie uma stack Compose chamada `nginx-teste`:

```yaml
services:
  nginx:
    image: nginx:alpine
    restart: unless-stopped
    ports:
      - "127.0.0.1:8080:80"
```

Clique em **Deploy**. No servidor, valide:

```bash
docker ps
curl http://127.0.0.1:8080
ls -la /opt/stacks/nginx-teste
```

O curl deve retornar HTML do Nginx. Remova a stack pelo painel após o teste. Se a porta 8080 estiver ocupada, use outra porta local livre.


[Compose de teste](../compose/nginx-teste/compose.yaml).

[Índice](../README.md) · [Próximo capítulo](09-manutencao.md)
