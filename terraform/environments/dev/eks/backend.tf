
terraform {
  backend "s3" {
    bucket       = "shopops-terraform-state-unique123"
    key          = "shopops/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
