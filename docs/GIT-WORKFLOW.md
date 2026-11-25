# Fluxo Git — VenomLab DevPira 2026

Este guia descreve o fluxo local e a publicação inicial no GitLab local, com GitHub como remoto futuro. Não coloque credenciais em comandos, arquivos versionados ou mensagens de commit.

## 1. Preparar o repositório remoto

O projeto vazio já foi criado no GitLab local com o slug `venomlab-devpira-2016` e namespace `rosnertech`. O slug contém `2016`, mas o evento é DevPira Festival 2026. A pasta local continua nomeada `venomlab-devpira-2026`; o nome da pasta não precisa coincidir com o nome remoto.

Configure a identidade somente neste repositório e confira `origin`. Se ainda não existir, adicione a URL SSH exibida pelo GitLab; se existir, atualize-a. No exemplo, substitua `<HOST_DO_GITLAB>` pelo host usado na URL de clone apresentada na interface:

```powershell
git config --local user.name "RosnerTech"
git config --local user.email "rosner@rosnertech.com.br"
git remote add origin ssh://git@<HOST_DO_GITLAB>:2224/rosnertech/venomlab-devpira-2016.git
git remote -v
```

Se o comando `git remote add` disser que `origin` já existe, use:

```powershell
git remote set-url origin ssh://git@<HOST_DO_GITLAB>:2224/rosnertech/venomlab-devpira-2016.git
```

Na primeira conexão, o SSH pode pedir confirmação da chave do servidor. No GitLab, consulte `https://<HOST_DO_GITLAB>/help/instance_configuration#ssh-host-keys-fingerprints` e compare a impressão digital publicada com a que o SSH mostrar antes de aceitar. Não desligue `StrictHostKeyChecking`. Depois, teste o acesso:

```powershell
ssh -T -p 2224 git@<HOST_DO_GITLAB>
git ls-remote origin
```

Use a URL exata da opção **Clone with SSH** no GitLab se ela diferir do exemplo. Não registre o endereço IP privado do GitLab neste repositório público.

## 2. Primeiro envio

Revise o conteúdo antes de adicionar os arquivos. O primeiro commit pode usar esta mensagem:

```text
chore: inicializa estrutura da palestra DevPira 2026
```

Comandos no PowerShell, executados na raiz do projeto:

```powershell
git status
git add README.md .gitignore docs/GIT-WORKFLOW.md PLANEJAMENTO-PALESTRA.md img/
git diff --cached
git commit -m "chore: inicializa estrutura da palestra DevPira 2026"
git push --set-upstream origin main
```

`git status` mostra os arquivos novos ou modificados; `git add` prepara apenas os caminhos indicados; `git diff --cached` permite revisar exatamente o que entrará no commit; `git commit` grava uma alteração local; `git push --set-upstream origin main` publica a branch `main` no GitLab e configura seu upstream. Se você não estiver na branch `main`, confira com `git branch --show-current` antes do push.

Quando o GitLab local estiver validado e o projeto for criado no GitHub, adicione o GitHub como segundo remoto (por exemplo `github`) em vez de substituir `origin`, caso queira publicar nos dois destinos:

```powershell
git remote add github git@github.com:SEU-USUARIO/venomlab-devpira-2016.git
git push --set-upstream github main
```

## 3. Trabalhar em uma alteração usando branch

Atualize a branch principal e crie uma branch curta para cada tarefa:

```powershell
git switch main
git pull --ff-only origin main
git switch -c docs/roteiro-demonstracao
```

Exemplos de nomes: `feat/pagina-festival`, `docs/terraform-passo-a-passo`, `fix/healthcheck-app`. Faça a alteração, depois revise e publique:

```powershell
git status
git diff
git add caminho/do/arquivo
git diff --cached
git commit -m "docs: documenta roteiro da demonstracao"
git push -u origin docs/roteiro-demonstracao
```

Abra um Pull Request (GitHub) ou Merge Request (GitLab) da branch para `main`. Revise o diff, verificações automatizadas e arquivos alterados; faça o merge somente após a revisão. Depois:

```powershell
git switch main
git pull --ff-only origin main
git branch -d docs/roteiro-demonstracao
```

## 4. Prefixos de commit (Conventional Commits)

Formato geral: `tipo: resumo curto, no imperativo e sem ponto final`. O tipo explica a natureza da mudança:

| Tipo | Quando usar | Exemplo |
| --- | --- | --- |
| `feat` | Adiciona funcionalidade | `feat: adiciona pagina do festival` |
| `fix` | Corrige defeito | `fix: corrige healthcheck do container` |
| `docs` | Altera documentação | `docs: explica fluxo de deploy` |
| `chore` | Manutenção sem mudança funcional | `chore: atualiza gitignore` |
| `refactor` | Reorganiza código sem alterar comportamento | `refactor: simplifica configuracao da app` |
| `test` | Adiciona ou ajusta testes | `test: valida endpoint de status` |
| `build` | Altera build ou dependências | `build: atualiza imagem base nginx` |
| `ci` | Altera pipeline de integração contínua | `ci: adiciona verificacao de secrets` |
| `perf` | Melhora desempenho | `perf: reduz tamanho da imagem` |
| `revert` | Reverte commit anterior | `revert: desfaz ajuste do healthcheck` |

Use `!` ou um rodapé `BREAKING CHANGE:` somente quando a alteração exigir uma mudança incompatível para quem consome o projeto. Não agrupe tarefas sem relação no mesmo commit.

## 5. Comandos de inspeção e correção

```powershell
git status --short --branch
git log --oneline --decorate -10
git diff
git diff --cached
git remote -v
```

- `git status --short --branch`: branch atual e resumo de alterações.
- `git log`: histórico recente de commits.
- `git diff`: mudanças ainda não preparadas.
- `git diff --cached`: mudanças preparadas para o próximo commit.
- `git remote -v`: URLs configuradas para buscar e publicar.

Se um commit local ainda não publicado precisar ser corrigido, altere os arquivos e use `git commit --amend` somente antes de compartilhar a branch. Evite `push --force`; se for realmente necessário em uma branch própria, prefira `--force-with-lease` e confirme que ninguém mais depende dela.

## 6. Publicação segura

Antes de cada commit e push:

1. Verifique `git status` e o diff completo.
2. Confirme que `.env`, state do Terraform, planos, chaves, tokens, senhas, backups e arquivos de clientes não estão sendo adicionados.
3. Execute as validações documentadas para a alteração.
4. Use uma branch e Pull Request/Merge Request para mudanças de conteúdo ou infraestrutura.
5. Nunca cole tokens em URLs de remote. Para autenticação, use o gerenciador de credenciais do Git ou SSH configurado localmente.

O autor fornecerá a mensagem proposta de commit e o comando de push sempre que solicitar uma publicação, conforme o fluxo combinado.
