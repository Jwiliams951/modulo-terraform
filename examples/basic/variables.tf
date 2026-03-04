variable "aws_region" {
  description = "Região AWS onde a instância será criada"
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
  description = "Tipo de instância EC2"
  type        = string
  default     = "t3.micro"
}

variable "instance_name" {
  description = "Nome da instância EC2"
  type        = string
  default     = "ubuntu-vm-terraform"
}

variable "key_name" {
  description = "Nome da chave SSH na AWS"
  type        = string
  default     = "terraform-ubuntu-key"
}

variable "user_data_file" {
  description = "Caminho para arquivo user_data (relativo ao diretório do exemplo)"
  type        = string
  default     = "../../docs/docker.sh"
}

variable "tags" {
  description = "Tags adicionais para a instância"
  type        = map(string)
  default     = {}
}

