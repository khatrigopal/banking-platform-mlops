locals {

  environment = "prod"

  location = "Central India"

  project = "banking"

  common_tags = {
    Environment = local.environment
    Project     = local.project
    ManagedBy   = "Terraform"
  }

}