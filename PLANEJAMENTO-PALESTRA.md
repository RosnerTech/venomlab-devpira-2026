# Planejamento da palestra DEVPIRA Festival 2026

## Tema

**Meu homelab como ambiente de aprendizado: da nuvem à infraestrutura própria**

## Stack da demonstração

```text
venomlab-devpira-2026
```

A stack será construída e validada no homelab antes do evento. O objetivo é demonstrar como um laboratório próprio pode apoiar aprendizado, automação, testes, documentação e operação de aplicações.

## Objetivo da palestra

Mostrar como o homelab evoluiu de um ambiente de experimentação para uma infraestrutura própria, utilizando ferramentas de automação, containers, proxy reverso, persistência e monitoramento.

A palestra não terá como foco uma ferramenta isolada. O foco será a jornada de aprendizado e as decisões práticas tomadas durante a construção e a migração da infraestrutura.

## Duração prevista

- 50 minutos no total;
- 40 minutos de conteúdo;
- 10 minutos para perguntas.

## Roteiro planejado

### 1. Apresentação

- Rosner Pelaes Nascimento;
- RosnerTech;
- Atuação com infraestrutura, redes e automação;
- O homelab como ambiente pessoal de aprendizado.

### 2. O que é um homelab

- Ambiente próprio para testar e aprender;
- Experimentação com baixo risco;
- Validação de arquiteturas;
- Erros controlados;
- Documentação e reprodução de ambientes.

### 3. O que motivou a criação do homelab

O homelab não surgiu apenas para resolver um problema específico. Ele foi construído para criar um ambiente próprio de aprendizado, experimentação e evolução técnica.

A motivação inclui:

- Entender melhor a infraestrutura que sustenta as aplicações;
- Testar mudanças antes de aplicá-las em ambientes externos;
- Aprender automação e operação de serviços;
- Ter controle sobre os próprios laboratórios;
- Transformar experimentos em projetos documentados.

### 4. Arquitetura geral

Apresentar uma visão simplificada do fluxo:

```text
Internet
   ↓
Domínio e DNS
   ↓
Nginx Proxy Manager
   ↓
Docker e Docker Compose
   ├── Blog
   ├── Aplicações pessoais
   ├── Serviços de apoio
   └── Monitoramento
```

Não publicar nomes reais de host, IPs, redes internas, tokens ou caminhos sensíveis.

### 5. Migração da nuvem para o homelab

Apresentar o processo de migração de aplicações hospedadas na Hetzner para o laboratório próprio:

- Inventário das aplicações;
- Backup dos dados;
- Preparação do homelab;
- Organização das redes e volumes;
- Deploy dos serviços;
- Validação;
- Plano de retorno;
- Atualização do acesso e do proxy.

### 6. Terraform e Ansible

Explicar a responsabilidade de cada ferramenta:

- Terraform para provisionamento;
- Ansible para configuração;
- Docker para execução das aplicações;
- Git para versionamento;
- Documentação para reprodução.

### 7. Docker e as stacks pessoais

Mostrar que as aplicações do homelab rodam em containers:

- Dockerfiles;
- Docker Compose;
- Imagens;
- Redes;
- Volumes;
- Variáveis de ambiente;
- Políticas de reinício;
- Imagens próprias publicadas no Docker Hub.

A imagem personalizada do GLPI pode aparecer como um exemplo da stack, sem ser o tema principal da palestra.

### 8. Segurança e documentação

Mensagem central:

> Documentar não é mostrar tudo. É saber exatamente o que você está mostrando.

Pontos abordados:

- Uso de placeholders;
- Proteção de tokens e credenciais;
- Gitleaks;
- Hostnames e nomes de redes;
- Labels de runners;
- Versões de imagens e possíveis CVEs;
- Logs;
- Diretivas de serviços;
- Secrets fora do repositório;
- Princípio do menor privilégio.

### 9. Demonstração prática

Fluxo principal:

1. Subir a stack com Docker Compose;
2. Mostrar os containers ativos;
3. Mostrar redes e volumes;
4. Acessar uma aplicação pelo proxy reverso;
5. Parar um serviço;
6. Mostrar logs e estado do serviço;
7. Restaurar o serviço;
8. Confirmar que os dados persistiram.

Comandos previstos:

```bash
docker compose up -d
docker compose ps
docker compose logs
docker volume ls
docker network ls
docker stop <container>
docker start <container>
```

### 10. Encerramento

- O que foi aprendido;
- O que ainda pode ser melhorado;
- Como começar um homelab pequeno;
- Importância de documentar;
- Repositório e materiais complementares;
- Perguntas.

## Níveis de demonstração

### Demonstração simples

- Subir a stack;
- Acessar a aplicação;
- Mostrar containers, redes e volumes.

### Demonstração intermediária

- Parar um serviço;
- Verificar logs;
- Restaurar o serviço;
- Validar a política de reinício.

### Demonstração avançada

- Executar Terraform;
- Executar Ansible;
- Fazer deploy automatizado;
- Validar a aplicação pelo proxy;
- Mostrar monitoramento no Zabbix ou Grafana.

## Plano de validação da stack

Antes da palestra, validar:

- Build das imagens;
- Execução do Compose;
- Comunicação entre containers;
- Persistência dos volumes;
- Acesso pelo Nginx Proxy Manager;
- Renovação ou funcionamento do HTTPS;
- Logs;
- Reinício automático;
- Backup e restauração;
- Monitoramento;
- Execução sem depender de internet durante a apresentação.

## Plano para gravação e transmissão

- Usar fonte grande no terminal;
- Remover notificações da área de trabalho;
- Não exibir credenciais;
- Não exibir IPs públicos ou nomes internos;
- Preparar uma gravação da demonstração;
- Manter a stack pronta antes do evento;
- Ter os comandos em um arquivo de texto;
- Levar uma cópia local das imagens;
- Ter slides e vídeos como plano B;
- Testar áudio, captura de tela e conexão antes da transmissão.

## O que não publicar

- Arquivos `.env` reais;
- Senhas;
- Tokens;
- Chaves SSH;
- IPs públicos;
- Hostnames internos;
- Nomes reais de redes;
- Labels de infraestrutura;
- Caminhos internos sensíveis;
- Logs sem revisão;
- Arquivos de backup com dados reais.

## Materiais que serão preparados

- Docker Compose da stack;
- Arquivo `.env.example`;
- Dockerfiles;
- Playbooks Ansible;
- Arquivos Terraform;
- Scripts de validação;
- README do projeto;
- Diagrama sanitizado;
- Capturas de tela;
- Vídeo de demonstração;
- Slides da palestra.

## Próxima etapa

Construir a stack `venomlab-devpira-2026`, validar o funcionamento no homelab e registrar:

- Arquivos utilizados;
- Comandos executados;
- Problemas encontrados;
- Ajustes realizados;
- Prints;
- Logs revisados;
- Resultado dos testes.

Depois que a stack estiver pronta, os arquivos do homelab serão enviados para revisão e será montada a versão final da apresentação.
