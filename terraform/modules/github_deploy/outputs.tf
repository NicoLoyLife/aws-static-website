output "role_arn" {
  description = "Rolle, die der Workflow über OIDC annimmt."
  value       = aws_iam_role.deploy.arn
}
