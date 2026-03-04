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

