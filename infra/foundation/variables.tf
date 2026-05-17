variable "region" {
  default = "eu-central-1"
}

variable "project_name" {
  default = "terraform-docker-app"
}

variable "notification_email" {
  description = "Email for SNS alerts"
}

variable "github_repo" {
  description = "GitHub repository in format owner/repo"
}
