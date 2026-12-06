# Das Root-Modul setzt die drei Module zusammen. Es liest die Eingaben aus
# terraform.tfvars, prüft sie in variables.tf und reicht nur weiter, was das
# jeweilige Modul braucht. Die Module hängen über ihre Outputs voneinander ab:
# monitoring und github_deploy kennen die Webseite nur über deren IDs und ARNs.

data "aws_caller_identity" "current" {}

# Privater S3-Bucket mit den Dateien und CloudFront davor.
module "website" {
  source = "./modules/website"

  project_name = var.project_name
  # Die Konto-ID macht den Namen weltweit eindeutig.
  bucket_name = "${var.project_name}-site-${data.aws_caller_identity.current.account_id}"
}

# Alarm bei Serverfehlern und monatliches Budget, beide melden per E-Mail.
module "monitoring" {
  source = "./modules/monitoring"

  providers = {
    aws           = aws
    aws.us_east_1 = aws.us_east_1
  }

  project_name         = var.project_name
  alert_email          = var.alert_email
  monthly_budget_usd   = var.monthly_budget_usd
  error_rate_threshold = var.error_rate_threshold
  distribution_id      = module.website.distribution_id
}

# Rolle, mit der GitHub Actions die Seite ohne dauerhafte Schlüssel hochlädt.
module "github_deploy" {
  source = "./modules/github_deploy"

  project_name                = var.project_name
  account_id                  = data.aws_caller_identity.current.account_id
  github_repository           = var.github_repository
  github_owner_id             = var.github_owner_id
  github_repository_id        = var.github_repository_id
  create_github_oidc_provider = var.create_github_oidc_provider
  site_bucket_arn             = module.website.bucket_arn
  distribution_arn            = module.website.distribution_arn
}
