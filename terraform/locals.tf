locals {

  common_tags = {
    Environment = var.environment
    Project     = "banking-platform"
    Owner       = "Gopal Khatri"
    ManagedBy   = "Terraform"
  }

}