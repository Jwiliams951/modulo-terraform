# Módulos Terraform

Este diretório contém os módulos locais do Terraform para organizar a infraestrutura.

## Estrutura

```
modules/
├── network/          # Módulo de Network (VPC, Security Groups)
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
└── ec2/              # Módulo de EC2 (Instâncias, AMI)
    ├── main.tf
    ├── variables.tf
    └── outputs.tf
```

## Módulo Network

Gerencia recursos de rede:
- VPC padrão
- Security Groups
- Regras de ingress (SSH, HTTP, HTTPS)

### Variáveis Principais
- `security_group_id`: ID do Security Group existente (opcional)
- `enable_ssh`: Habilitar regra SSH (padrão: true)
- `enable_http`: Habilitar regra HTTP (padrão: false)
- `enable_https`: Habilitar regra HTTPS (padrão: false)
- `ssh_cidr_blocks`: CIDR blocks para SSH (padrão: ["0.0.0.0/0"])

### Outputs
- `vpc_id`: ID da VPC
- `security_group_id`: ID do Security Group usado
- `vpc_cidr_block`: CIDR block da VPC

## Módulo EC2

Gerencia instâncias EC2:
- Busca AMI Ubuntu mais recente
- Cria instância EC2
- Configura user_data

### Variáveis Principais
- `instance_type`: Tipo de instância (padrão: "t3.micro")
- `instance_name`: Nome da instância
- `security_group_ids`: Lista de IDs dos Security Groups
- `key_name`: Nome da chave SSH
- `user_data_file`: Caminho para arquivo user_data
- `user_data`: Script user_data inline
- `tags`: Tags adicionais

### Outputs
- `instance_id`: ID da instância
- `instance_arn`: ARN da instância
- `instance_public_ip`: IP público
- `instance_public_dns`: DNS público
- `instance_private_ip`: IP privado
- `instance_private_dns`: DNS privado
- `ami_id`: ID da AMI usada

## Uso

Os módulos são chamados no `main.tf` raiz:

```hcl
module "network" {
  source = "./modules/network"
  # ... variáveis
}

module "ec2" {
  source = "./modules/ec2"
  security_group_ids = [module.network.security_group_id]
  # ... outras variáveis
}
```

