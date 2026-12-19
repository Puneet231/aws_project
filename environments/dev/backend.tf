terraform {
  backend "s3" {
    bucket       = "terraform-statefile-dev-new"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true

  }
}
