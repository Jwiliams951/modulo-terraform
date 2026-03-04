# Outputs do Módulo Network
output "vpc_id" {
  description = "ID da VPC"
  value       = module.network.vpc_id
}

output "security_group_id" {
  description = "ID do Security Group usado"
  value       = module.network.security_group_id
}

output "vpc_cidr_block" {
  description = "CIDR block da VPC"
  value       = module.network.vpc_cidr_block
}

# Outputs do Módulo EC2
output "instance_id" {
  description = "ID da instância EC2 criada"
  value       = module.ec2.instance_id
}

output "instance_arn" {
  description = "ARN da instância EC2"
  value       = module.ec2.instance_arn
}

output "instance_public_ip" {
  description = "IP público da instância EC2"
  value       = module.ec2.instance_public_ip
}

output "instance_public_dns" {
  description = "DNS público da instância EC2"
  value       = module.ec2.instance_public_dns
}

output "instance_private_ip" {
  description = "IP privado da instância EC2"
  value       = module.ec2.instance_private_ip
}

output "instance_private_dns" {
  description = "DNS privado da instância EC2"
  value       = module.ec2.instance_private_dns
}

output "ami_id" {
  description = "ID da AMI usada"
  value       = module.ec2.ami_id
}

# Output calculado
output "ssh_command" {
  description = "Comando SSH para conectar à instância"
  value       = var.key_name != "" ? "ssh -i ~/.ssh/${var.key_name} ubuntu@${module.ec2.instance_public_ip}" : "ssh ubuntu@${module.ec2.instance_public_ip}"
}

