terraform {
  required_version = ">= 1.11"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.73"
      # CloudFront meldet seine Metriken nur in us-east-1. Das Root-Modul
      # reicht dafür einen zweiten Provider mit dieser Region herein.
      configuration_aliases = [aws.us_east_1]
    }
  }
}
