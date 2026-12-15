# 9. Manutenção

[Índice](../README.md)

## Contexto

Backups devem ser protegidos e testados. Atualizações podem exigir janela de manutenção.

![Diagrama ilustrativo](../assets/manutencao.svg)

## Procedimento


### Backup e atualização do Dockge

Antes de atualizar, faça uma cópia consistente dos dados do painel. Parar o Dockge normalmente não interrompe as demais stacks. O backup abaixo não inclui os volumes dos bancos de dados.

```bash
cd /opt/dockge
docker compose stop
sudo sh -c 'umask 077; tar -czf /opt/backups/dockge-$(date +%F-%H%M).tar.gz -C /opt dockge stacks'
docker compose start
docker compose pull
docker compose up -d
docker compose ps
```

Se o backup falhar, reinicie o Dockge e resolva o problema antes de atualizar. Proteja as cópias, pois podem conter credenciais. Transfira-as para armazenamento externo e teste a restauração. Em produção, considere fixar versões das imagens.

### Próxima etapa: Traefik

```bash
docker network inspect proxy >/dev/null 2>&1 || docker network create proxy
```

Depois, configure Traefik, HTTPS e os serviços de aplicação.

## Script auxiliar

[Ver script](../scripts/09-backup.sh). Leia antes de executar; os comandos manuais acima são a referência.

[Índice](../README.md)
