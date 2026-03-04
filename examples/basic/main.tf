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

# Módulo VM Ubuntu
module "vm_ubuntu" {
  source = "../../modules/vm-ubuntu"

  # Configurações de Network
  enable_ssh  = true
  enable_http = false
  enable_https = false

  # Configurações de EC2
  instance_type = var.instance_type
  instance_name = var.instance_name
  key_name      = var.key_name
  user_data_file = var.user_data_file

  tags = var.tags
}

