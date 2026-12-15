# 7. Instalação do Dockge

[Índice](../README.md) · [Próximo capítulo](08-primeira-stack.md)

## Contexto

Dockge é uma interface para Compose, não um substituto do Docker. O socket concede controle elevado.

![Diagrama ilustrativo](../assets/dockge.svg)

## Procedimento


```bash
cd /opt/dockge
nano compose.yaml
```

```yaml
services:
  dockge:
    image: louislam/dockge:1
    container_name: dockge
    restart: unless-stopped
    ports:
      - "127.0.0.1:5001:5001"
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
      - ./data:/app/data
      - /opt/stacks:/opt/stacks
    environment:
      - DOCKGE_STACKS_DIR=/opt/stacks
      - TZ=America/Fortaleza
    logging:
      driver: json-file
      options:
        max-size: "10m"
        max-file: "3"
```

O caminho das stacks deve ser idêntico no host e no container. O socket Docker concede controle administrativo sobre o host. A configuração utiliza a imagem oficial da série 1, porta local e rotação de logs; não depende de PUID/PGID.

```bash
docker compose config
docker compose pull
docker compose up -d
docker compose ps
docker compose logs --tail=50
curl -I http://127.0.0.1:5001
```

Se houver falha, examine os logs e verifique a porta 5001. Arquivos gerados pelo container podem pertencer ao root; confira com `ls -la` e ajuste apenas arquivos específicos quando necessário.


## Script auxiliar

[Ver script](../scripts/07-dockge.sh). Leia antes de executar; os comandos manuais acima são a referência.

[Compose do Dockge](../compose/dockge/compose.yaml).

[Índice](../README.md) · [Próximo capítulo](08-primeira-stack.md)
