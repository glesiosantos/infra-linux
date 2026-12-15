# Infraestrutura Linux — Volume 01

Ubuntu Server 24.04 LTS · Docker · Dockge

Manual para QVendas e Qualmed. Execute os capítulos em ordem, mantendo acesso ao console e uma sessão SSH aberta. Os exemplos usam `glesio`; substitua IPs e portas conforme necessário.

## Índice

- [1. Preparação do Ubuntu](docs/01-ubuntu-usuario.md)
- [2. Segurança SSH](docs/02-ssh.md)
- [3. Firewall UFW](docs/03-ufw.md)
- [4. Fail2ban](docs/04-fail2ban.md)
- [5. Docker Engine e Compose](docs/05-docker.md)
- [6. Validação e diretórios](docs/06-diretorios.md)
- [7. Instalação do Dockge](docs/07-dockge.md)
- [8. Acesso e primeira stack](docs/08-primeira-stack.md)
- [9. Manutenção](docs/09-manutencao.md)

## Scripts

Execute a partir da raiz do repositório, por exemplo `bash scripts/01-preparar.sh`. Não execute todos de uma vez. Os scripts são auxiliares, não substituem validação manual. Use `ADMIN=outro` quando necessário. Os scripts de firewall e Fail2ban recebem a porta SSH como argumento. A abertura de 80/443 fica para a implantação do proxy.

## Validação

Scripts verificados com `bash -n`, não executados em servidor real. Imagens SVG são diagramas ilustrativos, não capturas de tela.

## Checklist

- [ ] Usuário glesio e sudo testados
- [ ] SSH por chave e nova conexão validados
- [ ] UFW ativo com portas necessárias
- [ ] Fail2ban ativo e proteção sshd validada
- [ ] Docker e Compose funcionando
- [ ] Dockge acessível pelo túnel SSH
- [ ] Stack Nginx validada e removida
- [ ] Backup e recuperação planejados

## Referências

- [Ubuntu Server](https://documentation.ubuntu.com/server/)
- [Docker Engine no Ubuntu](https://docs.docker.com/engine/install/ubuntu/)
- [Docker e firewall](https://docs.docker.com/engine/network/packet-filtering-firewalls/)
- [Dockge](https://github.com/louislam/dockge)
- [Fail2ban](https://github.com/fail2ban/fail2ban)
