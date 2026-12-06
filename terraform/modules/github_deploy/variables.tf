variable "project_name" {
  description = "Präfix für den Namen der Deploy-Rolle."
  type        = string
}

variable "account_id" {
  description = "ID des AWS-Kontos, gebraucht für die ARN eines vorhandenen OIDC-Providers."
  type        = string
}

variable "github_repository" {
  description = "GitHub-Repository im Format besitzer/name, dessen main-Branch die Rolle annehmen darf."
  type        = string
}

variable "github_owner_id" {
  description = "Numerische ID des GitHub-Kontos."
  type        = number
}

variable "github_repository_id" {
  description = "Numerische ID des GitHub-Repositorys."
  type        = number
}

variable "create_github_oidc_provider" {
  description = "true legt den OIDC-Provider für GitHub an, false benutzt einen vorhandenen mit."
  type        = bool
}

variable "site_bucket_arn" {
  description = "ARN des Buckets, in den die Rolle schreiben darf."
  type        = string
}

variable "distribution_arn" {
  description = "ARN der Distribution, deren Cache die Rolle leeren darf."
  type        = string
}
