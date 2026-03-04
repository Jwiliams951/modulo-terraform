# Buscar a VPC padrão
data "aws_vpc" "default" {
  default = true
}

# Buscar o Security Group padrão da VPC
data "aws_security_group" "default" {
  name   = "default"
  vpc_id = data.aws_vpc.default.id
}

# Adicionar regra SSH ao Security Group padrão
resource "aws_security_group_rule" "ssh_ingress" {
  count = var.enable_ssh ? 1 : 0

  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = var.ssh_cidr_blocks
  security_group_id = var.security_group_id != "" ? var.security_group_id : data.aws_security_group.default.id
  description       = "SSH access from Terraform"
}

# Adicionar regra HTTP ao Security Group padrão
resource "aws_security_group_rule" "http_ingress" {
  count = var.enable_http ? 1 : 0

  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  cidr_blocks       = var.http_cidr_blocks
  security_group_id = var.security_group_id != "" ? var.security_group_id : data.aws_security_group.default.id
  description       = "HTTP access from Terraform"
}

# Adicionar regra HTTPS ao Security Group padrão
resource "aws_security_group_rule" "https_ingress" {
  count = var.enable_https ? 1 : 0

  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks       = var.https_cidr_blocks
  security_group_id = var.security_group_id != "" ? var.security_group_id : data.aws_security_group.default.id
  description       = "HTTPS access from Terraform"
}

