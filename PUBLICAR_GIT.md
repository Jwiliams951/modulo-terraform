# Como Publicar o Módulo no Git

Este guia explica como publicar o módulo Terraform no Git para reutilização via `source = "git::..."`.

## Passo 1: Inicializar o Repositório Git

```bash
# No diretório raiz do projeto
cd /home/zabbixlab/vm-terraform-1

# Inicializar Git (se ainda não foi feito)
git init

# Verificar status
git status
```

## Passo 2: Adicionar Arquivos ao Git

```bash
# Adicionar todos os arquivos (exceto os ignorados pelo .gitignore)
git add .

# Ver o que será commitado
git status
```

## Passo 3: Fazer o Primeiro Commit

```bash
git commit -m "feat: módulo Terraform para VM Ubuntu na AWS

- Módulo network para VPC e Security Groups
- Módulo EC2 para instâncias Ubuntu
- Módulo vm-ubuntu que combina network + ec2
- Exemplos de uso
- Documentação completa"
```

## Passo 4: Criar Repositório no GitHub/GitLab

### GitHub

1. Acesse https://github.com/new
2. Crie um novo repositório (ex: `terraform-aws-ubuntu-vm`)
3. **NÃO** inicialize com README, .gitignore ou license (já temos)

### GitLab

1. Acesse https://gitlab.com/projects/new
2. Crie um novo projeto
3. Escolha "Create blank project"

## Passo 5: Conectar e Fazer Push

```bash
# Adicionar remote (substitua SEU_USUARIO e NOME_REPO)
git remote add origin https://github.com/SEU_USUARIO/NOME_REPO.git

# Ou se usar SSH
git remote add origin git@github.com:SEU_USUARIO/NOME_REPO.git

# Verificar remote
git remote -v

# Fazer push
git branch -M main
git push -u origin main
```

## Passo 6: Criar Tag para Versão (Opcional mas Recomendado)

```bash
# Criar tag v1.0.0
git tag -a v1.0.0 -m "Versão inicial do módulo"

# Fazer push das tags
git push origin v1.0.0

# Ou fazer push de todas as tags
git push origin --tags
```

## Passo 7: Usar o Módulo via Git

Agora você pode usar o módulo em qualquer projeto Terraform:

```hcl
module "vm_ubuntu" {
  source = "git::https://github.com/SEU_USUARIO/NOME_REPO.git//modules/vm-ubuntu?ref=main"

  instance_type = "t3.micro"
  instance_name = "minha-vm"
  key_name      = "minha-chave-ssh"
}
```

### Usar Versão Específica (Recomendado)

```hcl
module "vm_ubuntu" {
  source = "git::https://github.com/SEU_USUARIO/NOME_REPO.git//modules/vm-ubuntu?ref=v1.0.0"

  instance_type = "t3.micro"
  instance_name = "minha-vm"
  key_name      = "minha-chave-ssh"
}
```

### Usar Branch Específico

```hcl
module "vm_ubuntu" {
  source = "git::https://github.com/SEU_USUARIO/NOME_REPO.git//modules/vm-ubuntu?ref=develop"

  instance_type = "t3.micro"
  instance_name = "minha-vm"
  key_name      = "minha-chave-ssh"
}
```

## Estrutura do Repositório

```
terraform-aws-ubuntu-vm/
├── modules/
│   ├── network/          # Módulo de Network
│   ├── ec2/              # Módulo de EC2
│   └── vm-ubuntu/        # Módulo principal
├── examples/
│   └── basic/            # Exemplo de uso
├── docs/                  # Documentação
├── .gitignore
└── README.md
```

## Comandos Úteis

### Atualizar o Módulo

```bash
# Fazer alterações
# ...

# Commit
git add .
git commit -m "feat: nova funcionalidade"

# Push
git push origin main

# Criar nova tag
git tag -a v1.1.0 -m "Nova versão com funcionalidade X"
git push origin v1.1.0
```

### Verificar o que será commitado

```bash
git status
git diff --cached
```

## Boas Práticas

1. ✅ Use tags para versões estáveis
2. ✅ Mantenha o `main` estável
3. ✅ Use branches para desenvolvimento
4. ✅ Documente mudanças no README
5. ✅ Não commite credenciais (use .gitignore)
6. ✅ Não commite arquivos `.tfstate`

## Exemplo Completo de Uso

Depois de publicar, crie um novo projeto:

```bash
mkdir meu-projeto
cd meu-projeto
```

Crie `main.tf`:

```hcl
terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region     = "us-east-2"
  access_key = "SUA_KEY"
  secret_key = "SUA_SECRET"
}

module "vm_ubuntu" {
  source = "git::https://github.com/SEU_USUARIO/NOME_REPO.git//modules/vm-ubuntu?ref=v1.0.0"

  instance_type = "t3.micro"
  instance_name = "minha-vm"
  key_name      = "minha-chave-ssh"
  user_data_file = "./scripts/docker.sh"
  
  enable_ssh  = true
  enable_http = true
  enable_https = true
}

output "instance_ip" {
  value = module.vm_ubuntu.instance_public_ip
}

output "ssh_command" {
  value = module.vm_ubuntu.ssh_command
}
```

Execute:

```bash
terraform init
terraform plan
terraform apply
```

## Troubleshooting

### Erro: "module not found"

Certifique-se de que:
- A URL do Git está correta
- O caminho `//modules/vm-ubuntu` está correto
- A branch/tag existe no repositório

### Erro: "authentication required"

Para repositórios privados, use:
- SSH: `git::git@github.com:usuario/repo.git//...`
- Token: Configure credenciais no Terraform

