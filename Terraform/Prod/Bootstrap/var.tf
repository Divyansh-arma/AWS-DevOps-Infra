variable "region" {
  description = "The AWS region to for S3 backend and DynamoDB table"
  type        = string
  default     = "us-east-1"

}

variable "bucket_name" {
  description = "The name of the S3 bucket to store Terraform state"
  type        = string
  default     = "karma-state-prod-2026"

}

variable "Environment" {
  description = "The environment for which the infrastructure is being provisioned (e.g., dev, staging, prod)"
  type        = string
  default     = "Prod"

}

variable "dynamodb_table_name" {
  description = "The name of the DynamoDB table to use for Terraform state locking"
  type        = string
  default     = "terraform-lock-table"
}