# 4. Fail2ban

[Índice](../README.md) · [Próximo capítulo](05-docker.md)

## Contexto

Fail2ban lê eventos do journal e solicita bloqueios temporários ao firewall. Não substitui autenticação por chave.

![Diagrama ilustrativo](../assets/fail2ban.svg)

## Procedimento


O UFW controla portas; o Fail2ban analisa logs e bloqueia temporariamente IPs com falhas repetidas de autenticação. Instale diretamente no Ubuntu após ativar o UFW.

```bash
sudo apt update
sudo apt install -y fail2ban python3-systemd
sudo nano /etc/fail2ban/jail.d/sshd.local
```

Utilize um arquivo `.local` para preservar a configuração durante atualizações. Ajuste a porta se necessário.

```ini
[sshd]
enabled = true
port = 22
backend = systemd
banaction = ufw
maxretry = 5
findtime = 600
bantime = 3600
ignoreip = 127.0.0.1/8 ::1
```

A regra bloqueia um IP por uma hora após cinco falhas em dez minutos. No Nano, salve com Ctrl+O, Enter e Ctrl+X.

```bash
sudo fail2ban-client -t
sudo systemctl enable --now fail2ban
sudo systemctl restart fail2ban
sudo fail2ban-client status sshd
```

Resultado esperado: `Status for the jail: sshd`. Os contadores variam. Mantenha a sessão original aberta e teste outra conexão.

### Manutenção e recuperação

```bash
sudo journalctl -u fail2ban -n 50 --no-pager
sudo fail2ban-client reload
sudo fail2ban-client set sshd unbanip IP_ADDRESS
```

Substitua `IP_ADDRESS` pelo IP a desbloquear. Se perder o acesso, use o console do provedor. Esta configuração protege o SSH, não os containers ou o Traefik.


## Script auxiliar

[Ver script](../scripts/04-fail2ban.sh). Leia antes de executar; os comandos manuais acima são a referência.

[Índice](../README.md) · [Próximo capítulo](05-docker.md)
