variable "project_name" {
  description = "Präfix für die Namen von Topic, Alarm und Budget. Das Budget zählt nur Kosten mit diesem Wert im Tag Project."
  type        = string
}

variable "alert_email" {
  description = "Adresse für Alarme und Budget-Warnungen."
  type        = string
}

variable "monthly_budget_usd" {
  description = "Monatliches Budget in US-Dollar."
  type        = number
}

variable "error_rate_threshold" {
  description = "Anteil der Serverfehler in Prozent, ab dem der Alarm auslöst."
  type        = number
}

variable "distribution_id" {
  description = "ID der überwachten CloudFront-Distribution."
  type        = string
}
