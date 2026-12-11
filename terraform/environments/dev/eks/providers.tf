
provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project     = "ShopOps"
      Environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}
