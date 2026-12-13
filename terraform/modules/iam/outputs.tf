# Role ARN to associate with the Kubernetes service account.
output "workload_role_arn" {
  description = "IAM role ARN for the Bagisto Kubernetes workload."
  value       = aws_iam_role.bagisto_workload.arn
}

# OIDC provider ARN registered for this EKS cluster.
output "oidc_provider_arn" {
  description = "IAM OIDC provider ARN for EKS."
  value       = aws_iam_openid_connect_provider.eks.arn
}


# IAM role ARN for AWS Load Balancer Controller.
output "load_balancer_controller_role_arn" {
  description = "IAM role ARN for AWS Load Balancer Controller."
  value       = aws_iam_role.load_balancer_controller.arn
}


# IAM role ARN for External Secrets Operator.
output "external_secrets_role_arn" {
  description = "IAM role ARN assumed by External Secrets Operator."
  value       = aws_iam_role.external_secrets.arn
}
