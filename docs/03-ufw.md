# 3. Firewall UFW

[Índice](../README.md) · [Próximo capítulo](04-fail2ban.md)

## Contexto

UFW aplica regras de entrada e saída. A política padrão deve negar conexões não solicitadas.

![Diagrama ilustrativo](../assets/ufw.svg)

## Procedimento


```bash
sudo apt install -y ufw
sudo ufw status verbose
sudo ss -lntp
```

Identifique a porta SSH real. O exemplo assume 22. As portas 80 e 443 são reservadas para o futuro Traefik e podem permanecer fechadas até sua instalação.

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp comment 'SSH'
sudo ufw allow 80/tcp comment 'HTTP'
sudo ufw allow 443/tcp comment 'HTTPS'
sudo ufw enable
sudo ufw status verbose
```

Resultado esperado:

```text
Status: active
To          Action      From
22/tcp      ALLOW IN    Anywhere
80/tcp      ALLOW IN    Anywhere
443/tcp     ALLOW IN    Anywhere
```

Regras IPv6 também podem aparecer. Teste outra sessão SSH. Se houver firewall do provedor VPS, aplique restrições equivalentes.

> [!IMPORTANT]
> Portas publicadas pelo Docker podem contornar o UFW. Não publique bancos ou painéis administrativos em todas as interfaces. Utilize `127.0.0.1` para o Dockge e redes Docker para serviços internos.


## Script auxiliar

[Ver script](../scripts/03-ufw.sh). Leia antes de executar; os comandos manuais acima são a referência.

[Índice](../README.md) · [Próximo capítulo](04-fail2ban.md)
