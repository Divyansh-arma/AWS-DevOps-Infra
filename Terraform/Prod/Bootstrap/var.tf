variable "region" {
  description = "The AWS region to for S3 backend and DynamoDB table"
  type        = string

}

variable "bucket_name" {
  description = "The name of the S3 bucket to store Terraform state"
  type        = string

}

variable "Environment" {
  description = "The environment for which the infrastructure is being provisioned (e.g., dev, staging, prod)"
  type        = string
  
}

variable "dynamodb_table_name" {
  description = "The name of the DynamoDB table to use for Terraform state locking"
  type        = string
  default     = "terraform-lock-table"
}