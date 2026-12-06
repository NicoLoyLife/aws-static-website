output "aws_account_id" {
  description = "Konto, in dem Terraform die Ressourcen anlegt."
  value       = data.aws_caller_identity.current.account_id
}

output "site_bucket_name" {
  description = "Privater Bucket mit den Dateien der Webseite."
  value       = module.website.bucket_name
}

output "cloudfront_distribution_id" {
  description = "ID der Distribution, gebraucht für Cache-Invalidierungen."
  value       = module.website.distribution_id
}

output "github_deploy_role_arn" {
  description = "Rolle, die der Workflow über OIDC annimmt."
  value       = module.github_deploy.role_arn
}

output "website_url" {
  description = "Adresse, unter der die Webseite erreichbar ist."
  value       = "https://${module.website.domain_name}"
}
