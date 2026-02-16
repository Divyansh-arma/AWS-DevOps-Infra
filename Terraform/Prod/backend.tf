terraform {
  backend "s3" {
    bucket         = "karma-state-prod-2026"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-lock-table"
  }
}