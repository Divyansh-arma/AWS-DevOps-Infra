output "eks_cluster_id" {
    value = module.eks.cluster_id
    description = "The id of the EKS cluster created by the EKS module"
  
}