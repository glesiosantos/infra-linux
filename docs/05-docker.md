# 5. Docker Engine e Compose

[Índice](../README.md) · [Próximo capítulo](06-diretorios.md)

## Contexto

Docker Engine executa containers; Compose descreve serviços, redes e volumes em YAML.

![Diagrama ilustrativo](../assets/docker.svg)

## Procedimento


Para instalação nova, utilize o repositório oficial. Se o Docker já funciona, pule a instalação e execute os testes. Não remova pacotes de produção sem avaliar dependências.

```bash
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null <<EOF_DOCKER
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF_DOCKER

sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io \
  docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker
```

Se houver conflito com `docker.io`, `podman-docker` ou `containerd`, consulte a documentação oficial antes de substituir pacotes.

### Permitir Docker para glesio

```bash
sudo usermod -aG docker glesio
```

Saia e entre novamente na sessão SSH.

> [!WARNING]
> O grupo `docker` concede privilégios equivalentes aos de root. Restrinja a administradores confiáveis.


## Script auxiliar

[Ver script](../scripts/05-docker.sh). Leia antes de executar; os comandos manuais acima são a referência.

[Índice](../README.md) · [Próximo capítulo](06-diretorios.md)
