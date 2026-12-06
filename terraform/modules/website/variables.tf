variable "project_name" {
  description = "Präfix für die Namen der CloudFront-Ressourcen."
  type        = string
}

variable "bucket_name" {
  description = "Weltweit eindeutiger Name des Buckets mit den Dateien der Webseite."
  type        = string
}
