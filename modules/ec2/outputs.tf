output "instance_id" {
  description = "ID da instância EC2 criada"
  value       = aws_instance.ubuntu_vm.id
}

output "instance_arn" {
  description = "ARN da instância EC2"
  value       = aws_instance.ubuntu_vm.arn
}

output "instance_public_ip" {
  description = "IP público da instância EC2"
  value       = aws_instance.ubuntu_vm.public_ip
}

output "instance_public_dns" {
  description = "DNS público da instância EC2"
  value       = aws_instance.ubuntu_vm.public_dns
}

output "instance_private_ip" {
  description = "IP privado da instância EC2"
  value       = aws_instance.ubuntu_vm.private_ip
}

output "instance_private_dns" {
  description = "DNS privado da instância EC2"
  value       = aws_instance.ubuntu_vm.private_dns
}

output "ami_id" {
  description = "ID da AMI usada"
  value       = data.aws_ami.ubuntu.id
}

