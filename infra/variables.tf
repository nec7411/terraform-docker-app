variable "region" {
  default = "eu-central-1"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "project_name" {
  default = "terraform-docker-app"
}

variable "ssh_cidr" {
  description = "Your public IP in CIDR format"
}
