# Módulo de Network
module "network" {
  source = "../network"

  security_group_id = var.security_group_id
  enable_ssh        = var.enable_ssh
  enable_http       = var.enable_http
  enable_https      = var.enable_https
  ssh_cidr_blocks   = var.ssh_cidr_blocks
  http_cidr_blocks  = var.http_cidr_blocks
  https_cidr_blocks = var.https_cidr_blocks
}

# Módulo de EC2
module "ec2" {
  source = "../ec2"

  instance_type      = var.instance_type
  instance_name      = var.instance_name
  security_group_ids = [module.network.security_group_id]
  key_name           = var.key_name
  user_data_file     = var.user_data_file
  user_data          = var.user_data
  tags               = var.tags
}

