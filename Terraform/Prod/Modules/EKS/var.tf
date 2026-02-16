variable "region" {
  type    = string
}

variable "Environment" {
  type    = string
}

variable "eks_name" {
  type    = string
}

variable "public_subnets" {
  type    = list(string)
}

variable "private_subnets" {
  type    = list(string)
}

variable "vpc_id" {
  type    = string
}