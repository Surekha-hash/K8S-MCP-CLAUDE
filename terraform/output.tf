output "configured" {
  value = "aws eks update-kubeconfig --name ${aws_eks_cluster.mycluster.name} --region ap-south-2"
}

