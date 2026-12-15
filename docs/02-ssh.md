# 2. Segurança SSH

[Índice](../README.md) · [Próximo capítulo](03-ufw.md)

## Contexto

SSH cifra a comunicação. A chave privada permanece no computador; apenas a pública vai ao servidor.

![Diagrama ilustrativo](../assets/ssh.svg)

## Procedimento


No PowerShell do Windows, gere uma chave se ainda não possuir uma. Não sobrescreva chaves existentes.

```powershell
ssh-keygen -t ed25519
Get-Content $env:USERPROFILE\.ssh\id_ed25519.pub
```

No servidor, como `glesio`, cole somente a chave pública no arquivo:

```bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
nano ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
```

Teste a conexão por chave em outro terminal e confirme `sudo whoami`. Somente depois, se não houver outros usuários dependentes de senha, desative o login remoto por senha e root.

```bash
sudo nano /etc/ssh/sshd_config.d/00-hardening.conf
```

```ini
PermitRootLogin no
PasswordAuthentication no
KbdInteractiveAuthentication no
PubkeyAuthentication yes
```

```bash
sudo sshd -t
sudo sshd -T | grep -E 'permitrootlogin|passwordauthentication|pubkeyauthentication|kbdinteractiveauthentication'
```

Confira os valores efetivos e corrija eventuais erros antes de executar:

```bash
sudo systemctl reload ssh
```

> [!WARNING]
> Mantenha a sessão original aberta e teste novamente o acesso SSH antes de encerrá-la.


[Índice](../README.md) · [Próximo capítulo](03-ufw.md)
