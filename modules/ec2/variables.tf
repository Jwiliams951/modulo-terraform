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

variable "security_group_ids" {
  description = "Lista de IDs dos Security Groups"
  type        = list(string)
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
  description = "Caminho para arquivo user_data (tem prioridade sobre user_data)"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags adicionais para a instância"
  type        = map(string)
  default     = {}
}

