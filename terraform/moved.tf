# Bis Dezember 2026 lagen alle Ressourcen direkt im Root-Modul. Die moved-Blöcke
# teilen Terraform mit, dass sie nur in Module umgezogen sind. Terraform
# verschiebt sie dann im State, statt sie zu löschen und neu anzulegen. Wer das
# Projekt neu aufsetzt, ist davon nicht betroffen.

# Webseite
moved {
  from = aws_s3_bucket.site
  to   = module.website.aws_s3_bucket.site
}

moved {
  from = aws_s3_bucket_public_access_block.site
  to   = module.website.aws_s3_bucket_public_access_block.site
}

moved {
  from = aws_s3_bucket_ownership_controls.site
  to   = module.website.aws_s3_bucket_ownership_controls.site
}

moved {
  from = aws_s3_bucket_versioning.site
  to   = module.website.aws_s3_bucket_versioning.site
}

moved {
  from = aws_s3_bucket_server_side_encryption_configuration.site
  to   = module.website.aws_s3_bucket_server_side_encryption_configuration.site
}

moved {
  from = aws_s3_bucket_lifecycle_configuration.site
  to   = module.website.aws_s3_bucket_lifecycle_configuration.site
}

moved {
  from = aws_s3_bucket_policy.site
  to   = module.website.aws_s3_bucket_policy.site
}

moved {
  from = aws_cloudfront_origin_access_control.site
  to   = module.website.aws_cloudfront_origin_access_control.site
}

moved {
  from = aws_cloudfront_response_headers_policy.security
  to   = module.website.aws_cloudfront_response_headers_policy.security
}

moved {
  from = aws_cloudfront_distribution.site
  to   = module.website.aws_cloudfront_distribution.site
}

# Überwachung
moved {
  from = aws_sns_topic.alerts
  to   = module.monitoring.aws_sns_topic.alerts
}

moved {
  from = aws_sns_topic_subscription.alerts_email
  to   = module.monitoring.aws_sns_topic_subscription.alerts_email
}

moved {
  from = aws_cloudwatch_metric_alarm.cloudfront_5xx
  to   = module.monitoring.aws_cloudwatch_metric_alarm.cloudfront_5xx
}

moved {
  from = aws_budgets_budget.monthly
  to   = module.monitoring.aws_budgets_budget.monthly
}

# Deployment aus GitHub
moved {
  from = aws_iam_openid_connect_provider.github
  to   = module.github_deploy.aws_iam_openid_connect_provider.github
}

moved {
  from = aws_iam_role.github_deploy
  to   = module.github_deploy.aws_iam_role.deploy
}

moved {
  from = aws_iam_role_policy.github_deploy
  to   = module.github_deploy.aws_iam_role_policy.deploy
}
