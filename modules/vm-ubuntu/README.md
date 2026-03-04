# Módulo Terraform - VM Ubuntu na AWS

Módulo reutilizável para criar instâncias EC2 Ubuntu na AWS com configuração de rede e user_data.

## Uso

### Via Git

```hcl
module "vm_ubuntu" {
  source = "git::https://github.com/SEU_USUARIO/vm-terraform-1.git//modules/vm-ubuntu?ref=main"

  instance_type = "t3.micro"
  instance_name = "minha-vm"
  key_name      = "minha-chave-ssh"
}
```

### Via Git com Tag

```hcl
module "vm_ubuntu" {
  source = "git::https://github.com/SEU_USUARIO/vm-terraform-1.git//modules/vm-ubuntu?ref=v1.0.0"

  instance_type = "t3.micro"
  instance_name = "minha-vm"
  key_name      = "minha-chave-ssh"
}
```

## Requisitos

| Nome | Versão |
|------|--------|
| terraform | >= 1.0 |
| aws | ~> 5.0 |

## Providers

| Nome | Versão |
|------|--------|
| aws | ~> 5.0 |

## Inputs

| Nome | Descrição | Tipo | Padrão | Obrigatório |
|------|-----------|------|--------|-------------|
| instance_type | Tipo de instância EC2 | `string` | `"t3.micro"` | não |
| instance_name | Nome da instância | `string` | `"ubuntu-vm-terraform"` | não |
| key_name | Nome da chave SSH na AWS | `string` | `""` | não |
| user_data_file | Caminho para arquivo user_data | `string` | `""` | não |
| user_data | Script user_data inline | `string` | `""` | não |
| enable_ssh | Habilitar regra SSH | `bool` | `true` | não |
| enable_http | Habilitar regra HTTP | `bool` | `false` | não |
| enable_https | Habilitar regra HTTPS | `bool` | `false` | não |
| security_group_id | ID do Security Group existente | `string` | `""` | não |
| tags | Tags adicionais | `map(string)` | `{}` | não |

## Outputs

| Nome | Descrição |
|------|-----------|
| instance_id | ID da instância EC2 |
| instance_public_ip | IP público da instância |
| instance_public_dns | DNS público da instância |
| instance_private_ip | IP privado da instância |
| ssh_command | Comando SSH para conectar |
| vpc_id | ID da VPC |
| security_group_id | ID do Security Group usado |

## Exemplos

### Exemplo Básico

```hcl
module "vm_ubuntu" {
  source = "git::https://github.com/SEU_USUARIO/vm-terraform-1.git//modules/vm-ubuntu?ref=main"

  instance_type = "t3.micro"
  instance_name = "minha-vm"
  key_name      = "minha-chave-ssh"
}
```

### Exemplo com HTTP/HTTPS

```hcl
module "vm_ubuntu" {
  source = "git::https://github.com/SEU_USUARIO/vm-terraform-1.git//modules/vm-ubuntu?ref=main"

  instance_type = "t3.micro"
  instance_name = "web-server"
  key_name      = "minha-chave-ssh"
  
  enable_http  = true
  enable_https = true
}
```

### Exemplo com User Data

```hcl
module "vm_ubuntu" {
  source = "git::https://github.com/SEU_USUARIO/vm-terraform-1.git//modules/vm-ubuntu?ref=main"

  instance_type = "t3.micro"
  instance_name = "minha-vm"
  key_name      = "minha-chave-ssh"
  
  user_data = <<-EOF
    #!/bin/bash
    apt-get update
    apt-get install -y nginx
    systemctl start nginx
  EOF
}
```

## Licença

MIT

