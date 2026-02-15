variable "region" {
  type    = string
}

variable "Environment" {
  type    = string
}

variable "vpc_name" {
  type    = string
  
}

variable "vpc_cidr" {
  type    = string

}

variable "public_subnets" {
  type    = list(string)

}

variable "private_subnets" {
  type    = list(string)

}

variable "common_tags" {
  type    = map(string)

}