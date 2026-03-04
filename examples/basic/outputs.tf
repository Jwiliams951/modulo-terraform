output "instance_id" {
  description = "ID da instância EC2 criada"
  value       = module.vm_ubuntu.instance_id
}

output "instance_public_ip" {
  description = "IP público da instância EC2"
  value       = module.vm_ubuntu.instance_public_ip
}

output "instance_public_dns" {
  description = "DNS público da instância EC2"
  value       = module.vm_ubuntu.instance_public_dns
}

output "instance_private_ip" {
  description = "IP privado da instância EC2"
  value       = module.vm_ubuntu.instance_private_ip
}

output "ssh_command" {
  description = "Comando SSH para conectar à instância"
  value       = module.vm_ubuntu.ssh_command
}

output "vpc_id" {
  description = "ID da VPC"
  value       = module.vm_ubuntu.vpc_id
}

output "security_group_id" {
  description = "ID do Security Group usado"
  value       = module.vm_ubuntu.security_group_id
}

