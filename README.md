# Terraform - Módulo VM Ubuntu na AWS

Este projeto fornece um módulo Terraform reutilizável para criar instâncias EC2 Ubuntu na AWS com suporte a user_data e configuração de rede.

## Estrutura do Projeto

```
vm-terraform-1/
├── modules/
│   ├── network/          # Módulo de Network (VPC, Security Groups)
│   ├── ec2/              # Módulo de EC2 (Instâncias, AMI)
│   ├── vm-ubuntu/         # Módulo principal que combina network + ec2
│   └── README.md          # Documentação dos módulos
├── examples/
│   └── basic/             # Exemplo de uso do módulo
├── docs/
│   ├── docker.sh          # Script de instalação do Docker
│   └── SOLUCAO_DOCKER_PERMISSOES.md
└── README.md              # Este arquivo
```

## Módulo Principal: `vm-ubuntu`

O módulo `vm-ubuntu` combina os módulos `network` e `ec2` para criar uma solução completa de VM Ubuntu na AWS.

### Características

- ✅ Instância EC2 Ubuntu 22.04 LTS
- ✅ Configuração automática de Security Groups
- ✅ Suporte a user_data (arquivo ou inline)
- ✅ Suporte a chaves SSH
- ✅ Regras de firewall configuráveis (SSH, HTTP, HTTPS)
- ✅ Tags customizáveis

## Uso Rápido

### 1. Exemplo Básico

```hcl
module "vm_ubuntu" {
  source = "./modules/vm-ubuntu"

  instance_type = "t3.micro"
  instance_name = "minha-vm-ubuntu"
  key_name      = "minha-chave-ssh"
  user_data_file = "./docs/docker.sh"
}
```

### 2. Exemplo Completo

Veja o diretório `examples/basic/` para um exemplo completo de uso.

```bash
cd examples/basic
cp terraform.tfvars.example terraform.tfvars
# Edite terraform.tfvars com suas credenciais
terraform init
terraform plan
terraform apply
```

## Variáveis do Módulo `vm-ubuntu`

### Network

| Variável | Tipo | Padrão | Descrição |
|----------|------|--------|-----------|
| `security_group_id` | string | `""` | ID do Security Group existente (vazio = usar padrão) |
| `enable_ssh` | bool | `true` | Habilitar regra SSH (porta 22) |
| `enable_http` | bool | `false` | Habilitar regra HTTP (porta 80) |
| `enable_https` | bool | `false` | Habilitar regra HTTPS (porta 443) |
| `ssh_cidr_blocks` | list(string) | `["0.0.0.0/0"]` | CIDR blocks para SSH |
| `http_cidr_blocks` | list(string) | `["0.0.0.0/0"]` | CIDR blocks para HTTP |
| `https_cidr_blocks` | list(string) | `["0.0.0.0/0"]` | CIDR blocks para HTTPS |

### EC2

| Variável | Tipo | Padrão | Descrição |
|----------|------|--------|-----------|
| `instance_type` | string | `"t3.micro"` | Tipo de instância EC2 |
| `instance_name` | string | `"ubuntu-vm-terraform"` | Nome da instância |
| `key_name` | string | `""` | Nome da chave SSH na AWS |
| `user_data_file` | string | `""` | Caminho para arquivo user_data |
| `user_data` | string | `""` | Script user_data inline |
| `tags` | map(string) | `{}` | Tags adicionais |

## Outputs do Módulo

| Output | Descrição |
|-------|-----------|
| `instance_id` | ID da instância EC2 |
| `instance_public_ip` | IP público da instância |
| `instance_public_dns` | DNS público da instância |
| `instance_private_ip` | IP privado da instância |
| `ssh_command` | Comando SSH para conectar |
| `vpc_id` | ID da VPC |
| `security_group_id` | ID do Security Group usado |

## Exemplo de Output

```hcl
output "ssh_command" {
  value = module.vm_ubuntu.ssh_command
}

output "instance_ip" {
  value = module.vm_ubuntu.instance_public_ip
}
```

## Pré-requisitos

- Terraform >= 1.0
- Credenciais AWS configuradas
- Chave SSH criada na AWS (opcional)

## Permissões IAM Necessárias

Veja o arquivo `iam-policy.json` para as permissões necessárias.

## Scripts Auxiliares

- `criar-chave-ssh.sh`: Script para criar e importar chave SSH

## Documentação Adicional

- `modules/README.md`: Documentação detalhada dos módulos
- `docs/SOLUCAO_DOCKER_PERMISSOES.md`: Solução para problemas de permissões do Docker

## Licença

Este projeto é fornecido como está, sem garantias.

