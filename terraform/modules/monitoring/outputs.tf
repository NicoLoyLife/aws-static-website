output "alerts_topic_arn" {
  description = "SNS-Topic für Alarme, an das sich weitere Alarme hängen lassen."
  value       = aws_sns_topic.alerts.arn
}
