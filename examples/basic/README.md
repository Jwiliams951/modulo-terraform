# Exemplo Básico - VM Ubuntu na AWS

Este exemplo demonstra como usar o módulo `vm-ubuntu` para criar uma instância EC2 Ubuntu na AWS.

## Configuração

1. **Copie o arquivo de exemplo:**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. **Edite `terraform.tfvars` com suas credenciais:**
   ```hcl
   aws_region            = "us-east-2"
   aws_access_key_id     = "SUA_ACCESS_KEY_ID"
   aws_secret_access_key = "SUA_SECRET_ACCESS_KEY"
   instance_type         = "t3.micro"
   instance_name         = "ubuntu-vm-terraform"
   key_name              = "terraform-ubuntu-key"
   ```

## Uso

```bash
# Inicializar Terraform
terraform init

# Ver o plano
terraform plan

# Aplicar
terraform apply

# Ver outputs
terraform output

# Destruir
terraform destroy
```

## Outputs

Após aplicar, você verá:
- `instance_id`: ID da instância
- `instance_public_ip`: IP público
- `ssh_command`: Comando para conectar via SSH

## Personalização

Você pode personalizar o módulo editando as variáveis em `terraform.tfvars`:

```hcl
# Habilitar HTTP e HTTPS
enable_http  = true
enable_https = true

# Usar Security Group existente
# security_group_id = "sg-xxxxxxxxxxxxx"

# Tags customizadas
tags = {
  Environment = "dev"
  Project     = "terraform-vm"
}
```

