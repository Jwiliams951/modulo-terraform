# Variáveis do Módulo Network
variable "security_group_id" {
  description = "ID do Security Group existente a ser usado (deixe vazio para usar o padrão)"
  type        = string
  default     = ""
}

variable "enable_ssh" {
  description = "Habilitar regra SSH (porta 22)"
  type        = bool
  default     = true
}

variable "enable_http" {
  description = "Habilitar regra HTTP (porta 80)"
  type        = bool
  default     = false
}

variable "enable_https" {
  description = "Habilitar regra HTTPS (porta 443)"
  type        = bool
  default     = false
}

variable "ssh_cidr_blocks" {
  description = "CIDR blocks permitidos para SSH"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "http_cidr_blocks" {
  description = "CIDR blocks permitidos para HTTP"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "https_cidr_blocks" {
  description = "CIDR blocks permitidos para HTTPS"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

# Variáveis do Módulo EC2
variable "instance_type" {
  description = "Tipo de instância EC2 (t3.micro é elegível para Free Tier)"
  type        = string
  default     = "t3.micro"
}

variable "instance_name" {
  description = "Nome da instância EC2"
  type        = string
  default     = "ubuntu-vm-terraform"
}

variable "key_name" {
  description = "Nome da chave SSH na AWS (deixe vazio para não usar chave)"
  type        = string
  default     = ""
}

variable "user_data" {
  description = "Script user_data inline (ignorado se user_data_file for especificado)"
  type        = string
  default     = ""
}

variable "user_data_file" {
  description = "Caminho para arquivo user_data (tem prioridade sobre user_data). Caminho relativo ao diretório do módulo."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags adicionais para a instância"
  type        = map(string)
  default     = {}
}

