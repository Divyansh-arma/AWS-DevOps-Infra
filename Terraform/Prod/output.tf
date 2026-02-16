output "vpc_id" {
  value = module.vpc.vpc_id
}

output "private_subnets" {
  value       = module.vpc.private_subnets
  description = "The private subnets created by the VPC module"
}

output "public_subnets" {
  value       = module.vpc.public_subnets
  description = "The public subnets created by the VPC module"

}

output "eks_cluster_id" {
  value       = module.eks.cluster_id
  description = "The id of the EKS cluster created by the EKS module"

}