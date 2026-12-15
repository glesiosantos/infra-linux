# 1. Preparação do Ubuntu

[Índice](../README.md) · [Próximo capítulo](02-ssh.md)

## Contexto

O Ubuntu é a base do servidor. O sudo permite executar tarefas administrativas sem manter uma sessão root.

![Diagrama ilustrativo](../assets/ubuntu-usuario.svg)

## Procedimento


Acesse com a conta administrativa inicial. Se estiver como root, dispense o prefixo `sudo`.

```bash
sudo apt update
sudo apt upgrade -y
sudo apt install -y curl ca-certificates nano git ufw openssh-server
cat /etc/os-release
free -h
df -h
```

### Criar usuário não root

```bash
sudo adduser glesio
sudo usermod -aG sudo glesio
groups glesio
su - glesio
whoami
sudo whoami
```

Defina uma senha forte. O primeiro `whoami` deve retornar `glesio`; o segundo, `root`.

### Acesso remoto

```bash
sudo systemctl enable --now ssh
sudo ss -lntp | grep ssh
```

Em outro terminal do computador:

```bash
ssh glesio@IP_DO_SERVIDOR
```

Se usar porta diferente de 22, informe `-p PORTA`. Mantenha a sessão original aberta até validar o acesso.


## Script auxiliar

[Ver script](../scripts/01-preparar.sh). Leia antes de executar; os comandos manuais acima são a referência.

[Índice](../README.md) · [Próximo capítulo](02-ssh.md)
