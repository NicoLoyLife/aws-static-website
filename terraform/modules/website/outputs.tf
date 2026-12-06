output "bucket_name" {
  description = "Name des privaten Buckets mit den Dateien der Webseite."
  value       = aws_s3_bucket.site.id
}

output "bucket_arn" {
  description = "ARN des Buckets, gebraucht für die Rechte der Deploy-Rolle."
  value       = aws_s3_bucket.site.arn
}

output "distribution_id" {
  description = "ID der CloudFront-Distribution, gebraucht für Alarm und Cache-Invalidierung."
  value       = aws_cloudfront_distribution.site.id
}

output "distribution_arn" {
  description = "ARN der CloudFront-Distribution, gebraucht für die Rechte der Deploy-Rolle."
  value       = aws_cloudfront_distribution.site.arn
}

output "domain_name" {
  description = "Domain, unter der CloudFront die Webseite ausliefert."
  value       = aws_cloudfront_distribution.site.domain_name
}
