output "vpc_id" {
  description = "ID da VPC padrão"
  value       = data.aws_vpc.default.id
}

output "security_group_id" {
  description = "ID do Security Group usado"
  value       = var.security_group_id != "" ? var.security_group_id : data.aws_security_group.default.id
}

output "vpc_cidr_block" {
  description = "CIDR block da VPC"
  value       = data.aws_vpc.default.cidr_block
}

