output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}

output "cloudwatch_log_group_name" {
  value = aws_cloudwatch_log_group.app.name
}

output "sns_topic_arn" {
  value = aws_sns_topic.alerts.arn
}

output "github_actions_role_arn" {
  value = aws_iam_role.github_actions.arn
}
