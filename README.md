# VenomLab DevPira — edição 2026

<p align="center">
  <img src="img/DEVPIRA10Branco.png" alt="Logo de 10 anos do DevPira" width="220">
</p>

![Linux](https://img.shields.io/badge/Linux-Debian%2013-A81D33?logo=debian&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-Infrastructure%20as%20Code-844FBA?logo=terraform&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-Automation-EE0000?logo=ansible&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?logo=docker&logoColor=white)
![Git](https://img.shields.io/badge/Git-Version%20Control-F05032?logo=git&logoColor=white)

*Badges representam as tecnologias previstas para a demonstração; a implementação da stack ainda será preparada.*

Repositório **`venomlab-devpira-2016`**, conforme criado no GitLab local. O sufixo `2016` faz parte do slug informado para o projeto; a palestra e o evento são de **2026**.

Projeto demonstrativo da palestra **“Meu homelab como ambiente de aprendizado: da nuvem à infraestrutura própria”**, apresentada no **DevPira Festival 2026**.

O repositório documentará uma demonstração reproduzível de provisionamento de uma VM com Terraform, configuração com Ansible e publicação de uma aplicação simples em container. A stack será construída e validada antes do evento. Os arquivos de infraestrutura serão incluídos após a revisão e sanitização do ambiente real.

> **Descrição do projeto:** Demonstração prática de homelab no DevPira Festival 2026: provisionamento de VM com Terraform, configuração com Ansible e deploy de aplicação com Docker Compose.

## Identidade visual

O logo oficial de 10 anos do DevPira está em `img/DEVPIRA10Branco.png`; a versão branca está em `img/DEVPIRA10Preto.png`. O logo pessoal RosnerTech será adicionado quando a versão final estiver disponível.

## O que a demonstração pretende mostrar

1. Provisionar uma VM Linux usando Terraform.
2. Configurar hostname, usuário, SSH, fuso horário, QEMU Guest Agent, Zabbix Agent 2 e ferramentas básicas com Ansible.
3. Publicar uma página temática do festival usando Docker Compose.
4. Validar serviço, logs e persistência.
5. Explicar branches, commits e práticas seguras de versionamento.

O escopo final pode ser ajustado conforme o tempo de palco e os ensaios. Não use este repositório como inventário completo do homelab: ele deve conter somente os arquivos necessários para reproduzir a demonstração.

## Estrutura planejada

```text
venomlab-devpira-2026/
├── img/                 # Logos e imagens autorizadas para publicação
├── terraform/           # Provisionamento da VM (a preparar)
├── ansible/             # Configuração da VM (a preparar)
├── app/                 # Página demonstrativa e Dockerfile (a preparar)
├── docs/                # Arquitetura, roteiro e validações
├── .env.example         # Modelo sem credenciais, quando necessário
├── .gitignore
└── README.md
```

## Segurança antes de publicar

- Nunca versionar senhas, tokens, chaves privadas, arquivos `.env` reais ou backups.
- Usar placeholders em exemplos de IP, hostname, domínio e nomes de rede do laboratório.
- Revisar Terraform state e planos: podem conter dados sensíveis; não os publicar.
- Não incluir dados ou configurações de clientes.
- Validar todo `git diff` antes de criar commit e revisar novamente antes do push.
- Preferir credenciais temporárias ou secrets no ambiente de execução; não gravá-las no código.

## Desenvolvimento local

Os comandos e o fluxo recomendado de branches, commits e publicação estão em [docs/GIT-WORKFLOW.md](docs/GIT-WORKFLOW.md). O remoto inicial é o GitLab local; a publicação no GitHub será configurada depois. A pasta de trabalho local pode ter nome diferente do slug remoto.

## Créditos

- **Palestrante e autor:** RosnerTech
- **Contato:** [rosner@rosnertech.com.br](mailto:rosner@rosnertech.com.br) · [rosner@rosnertech.dev.br](mailto:rosner@rosnertech.dev.br)
- **Evento:** DevPira Festival 2026
