# Buscar a AMI mais recente do Ubuntu 22.04 LTS
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Criar a instância EC2 Ubuntu
resource "aws_instance" "ubuntu_vm" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  vpc_security_group_ids = var.security_group_ids

  key_name = var.key_name != "" ? var.key_name : null

  user_data = var.user_data_file != "" ? (
    startswith(var.user_data_file, "/") || startswith(var.user_data_file, "./") || startswith(var.user_data_file, "../") 
      ? file(var.user_data_file) 
      : file("${path.module}/${var.user_data_file}")
  ) : var.user_data

  tags = merge(
    {
      Name = var.instance_name
    },
    var.tags
  )
}

