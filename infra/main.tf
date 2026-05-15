provider "aws" {
  region = var.region
}

module "security_group" {
  source       = "./modules/security-group"
  project_name = var.project_name
  ssh_cidr     = var.ssh_cidr
}

module "ec2" {
  source            = "./modules/ec2"
  project_name      = var.project_name
  ami_id            = "ami-02003f9f0fde924ea"
  instance_type     = var.instance_type
  security_group_id = module.security_group.security_group_id
  user_data_path    = "${path.module}/scripts/user_data.sh"
}
