provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project     = "Terraform-Bootcamp"
      Environment = "Lab"
      ManagedBy   = "Terraform"
      Owner       = "Asif"
    }
  }
}
