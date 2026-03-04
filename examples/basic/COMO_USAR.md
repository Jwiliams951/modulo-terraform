# Como Usar o Módulo para Criar uma VM

## Opção 1: Usar o Exemplo Básico (Recomendado)

### Passo 1: Configure as credenciais

```bash
cd examples/basic
cp terraform.tfvars.example terraform.tfvars
```

### Passo 2: Edite o `terraform.tfvars`

```hcl
aws_region            = "us-east-2"
aws_access_key_id     = "SUA_ACCESS_KEY_ID"
aws_secret_access_key = "SUA_SECRET_ACCESS_KEY"

instance_type = "t3.micro"
instance_name = "minha-nova-vm"
key_name      = "terraform-ubuntu-key"
user_data_file = "../../docs/docker.sh"
```

### Passo 3: Execute o Terraform

```bash
# Inicializar
terraform init

# Ver o plano
terraform plan

# Criar a VM
terraform apply

# Ver informações da VM criada
terraform output
```

## Opção 2: Usar o Módulo em um Novo Projeto

### Passo 1: Crie um novo diretório

```bash
mkdir meu-projeto-vm
cd meu-projeto-vm
```

### Passo 2: Crie o arquivo `main.tf`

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
  region     = var.aws_region
  access_key = var.aws_access_key_id
  secret_key = var.aws_secret_access_key
}

module "vm_ubuntu" {
  source = "../modules/vm-ubuntu"

  # Configurações de Network
  enable_ssh  = true
  enable_http = false
  enable_https = false

  # Configurações de EC2
  instance_type = var.instance_type
  instance_name = var.instance_name
  key_name      = var.key_name
  user_data_file = var.user_data_file

  tags = {
    Environment = "production"
    Project     = "meu-projeto"
  }
}
```

### Passo 3: Crie o arquivo `variables.tf`

```hcl
variable "aws_region" {
  description = "Região AWS"
  type        = string
  default     = "us-east-2"
}

variable "aws_access_key_id" {
  description = "AWS Access Key ID"
  type        = string
  sensitive   = true
}

variable "aws_secret_access_key" {
  description = "AWS Secret Access Key"
  type        = string
  sensitive   = true
}

variable "instance_type" {
  description = "Tipo de instância"
  type        = string
  default     = "t3.micro"
}

variable "instance_name" {
  description = "Nome da instância"
  type        = string
  default     = "minha-vm"
}

variable "key_name" {
  description = "Nome da chave SSH"
  type        = string
  default     = "terraform-ubuntu-key"
}

variable "user_data_file" {
  description = "Caminho para o script user_data"
  type        = string
  default     = "../docs/docker.sh"
}
```

### Passo 4: Crie o arquivo `outputs.tf`

```hcl
output "instance_id" {
  value = module.vm_ubuntu.instance_id
}

output "instance_public_ip" {
  value = module.vm_ubuntu.instance_public_ip
}

output "ssh_command" {
  value = module.vm_ubuntu.ssh_command
}
```

### Passo 5: Crie o arquivo `terraform.tfvars`

```hcl
aws_region            = "us-east-2"
aws_access_key_id     = "SUA_ACCESS_KEY_ID"
aws_secret_access_key = "SUA_SECRET_ACCESS_KEY"

instance_type = "t3.micro"
instance_name = "minha-vm-ubuntu"
key_name      = "terraform-ubuntu-key"
user_data_file = "../docs/docker.sh"
```

### Passo 6: Execute

```bash
terraform init
terraform plan
terraform apply
```

## Opção 3: Múltiplas VMs

Para criar múltiplas VMs, use o módulo várias vezes:

```hcl
module "vm_ubuntu_1" {
  source = "../modules/vm-ubuntu"
  
  instance_name = "vm-ubuntu-1"
  instance_type = "t3.micro"
  key_name      = "terraform-ubuntu-key"
}

module "vm_ubuntu_2" {
  source = "../modules/vm-ubuntu"
  
  instance_name = "vm-ubuntu-2"
  instance_type = "t3.micro"
  key_name      = "terraform-ubuntu-key"
}
```

## Personalizações Avançadas

### Habilitar HTTP e HTTPS

```hcl
module "vm_ubuntu" {
  source = "../modules/vm-ubuntu"
  
  enable_http  = true
  enable_https = true
  
  # ... outras configurações
}
```

### Usar Security Group Existente

```hcl
module "vm_ubuntu" {
  source = "../modules/vm-ubuntu"
  
  security_group_id = "sg-xxxxxxxxxxxxx"
  
  # ... outras configurações
}
```

### User Data Inline

```hcl
module "vm_ubuntu" {
  source = "../modules/vm-ubuntu"
  
  user_data = <<-EOF
    #!/bin/bash
    apt-get update
    apt-get install -y nginx
    systemctl start nginx
  EOF
  
  # ... outras configurações
}
```

### Restringir Acesso SSH

```hcl
module "vm_ubuntu" {
  source = "../modules/vm-ubuntu"
  
  ssh_cidr_blocks = ["203.0.113.0/24"]  # Apenas seu IP
  
  # ... outras configurações
}
```

## Verificar Outputs

Após criar a VM:

```bash
terraform output
```

Isso mostrará:
- `instance_id`: ID da instância
- `instance_public_ip`: IP público
- `ssh_command`: Comando para conectar via SSH

## Destruir a VM

```bash
terraform destroy
```

