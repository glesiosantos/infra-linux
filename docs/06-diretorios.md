# 6. Validação e diretórios

[Índice](../README.md) · [Próximo capítulo](07-dockge.md)

## Contexto

Separar configuração, stacks e backups facilita migração. Permissões de diretórios não substituem backups.

![Diagrama ilustrativo](../assets/diretorios.svg)

## Procedimento


```bash
id
docker version
docker compose version
docker run --rm hello-world
docker ps
```

O teste deve apresentar `Hello from Docker!`. Se houver erro de permissão, confira o grupo Docker e reconecte.

```bash
sudo mkdir -p /opt/dockge /opt/stacks /opt/backups
sudo chown glesio:glesio /opt/dockge /opt/stacks /opt/backups
sudo chmod 750 /opt/dockge /opt/stacks /opt/backups
```

```text
/opt/
├── dockge/   # Configuração e dados do painel
├── stacks/   # Arquivos Compose das aplicações
└── backups/  # Cópias locais temporárias
```

Transfira também os backups para armazenamento externo seguro.


## Script auxiliar

[Ver script](../scripts/06-diretorios.sh). Leia antes de executar; os comandos manuais acima são a referência.

[Índice](../README.md) · [Próximo capítulo](07-dockge.md)
