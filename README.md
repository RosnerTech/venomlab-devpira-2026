# Homelab como ambiente de aprendizado

Materiais da palestra **“Homelab como ambiente de aprendizado”**, apresentada por Rosner Nascimento no DEVPIRA Festival 2026.

![DEVPIRA Festival 2026](https://img.shields.io/badge/DEVPIRA_Festival-2026-11161D?style=for-the-badge)
![Trilha Arquitetura e Infra](https://img.shields.io/badge/Trilha-Arquitetura%20%26%20Infra-52B98D?style=for-the-badge)
![RosnerTech](https://img.shields.io/badge/Autor-RosnerTech-52B98D?style=for-the-badge)

A palestra conta como um laboratório doméstico se tornou um ambiente para aprender, experimentar e operar tecnologias no dia a dia.

## Materiais

- [Apresentação](apresentacao/Homelab_Ambiente_de_Aprendizado_DEVPIRA_2026_v7.pptx)
- [Roteiro de estudo e demonstração prática](docs/Roteiro_de_estudo_Homelab_DEVPIRA_2026_v1.md)

## Temas da palestra

- O que é um homelab e como começar com equipamentos disponíveis.
- Virtualização com Proxmox VE e organização das VMs.
- Automação de redes com equipamentos Cisco, Palo Alto e Juniper.
- Stacks com Docker, observabilidade com Zabbix e Grafana, gestão com Portainer e automação residencial com Home Assistant.
- Segurança, acesso remoto por VPN, disponibilidade e limites de um ambiente doméstico.
- Demonstração de provisionamento com Terraform e configuração/deploy com Ansible, WSL e Docker Compose.

## Demonstração

O material acompanha o fluxo usado na palestra: Terraform provisiona uma VM no Proxmox; Ansible, executado pelo Ubuntu no WSL, configura o Debian e publica a aplicação; Docker Compose inicia o serviço web. A demonstração é voltada ao aprendizado em laboratório.

Os arquivos de infraestrutura e configuração local da stack ficam fora do escopo deste repositório. Não publique `.env`, credenciais, chaves privadas, state ou planos Terraform.

## Sobre o autor

**Rosner Nascimento — Systems Engineer | Network Automation**
Criador do RosnerTech, onde compartilha projetos e aprendizados sobre infraestrutura, redes, automação e DevOps.

- LinkedIn: [Rosner Pelaes Nascimento](https://www.linkedin.com/in/rosner-pelaes-nascimento/)
- Blog: [blog.rosnertech.com.br](https://blog.rosnertech.com.br/)
- YouTube: [@rosnertech](https://youtube.com/@rosnertech)
- E-mail: [rosner@rosnertech.com.br](mailto:rosner@rosnertech.com.br)

## Licenças e marcas

Os materiais são compartilhados para fins educacionais. Marcas, logotipos e imagens de terceiros permanecem de seus respectivos titulares. Consulte a organização do DEVPIRA Festival antes de reutilizar os recursos visuais oficiais do evento.
