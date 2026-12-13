# Name of the Kubernetes namespace where the application runs.
variable "kubernetes_namespace" {
  description = "Kubernetes namespace for the Bagisto application."
  type        = string
  default     = "bagisto"
}

# Kubernetes service account trusted by the IAM role.
variable "service_account_name" {
  description = "Service account used by the Bagisto workload."
  type        = string
  default     = "bagisto-service-account"
}

# OIDC issuer URL exposed by the EKS cluster.
variable "oidc_issuer_url" {
  description = "OIDC issuer URL of the EKS cluster."
  type        = string
}

# S3 bucket to which the application needs access.
variable "media_bucket_arn" {
  description = "ARN of the private Bagisto media bucket."
  type        = string
}

# Common resource tags.
variable "tags" {
  description = "Tags applied to IAM resources."
  type        = map(string)
  default     = {}
}

# Unique IAM role name for this application environment.
variable "role_name" {
  description = "Name of the IAM role assumed by the Bagisto workload."
  type        = string
}

# IAM role name for AWS Load Balancer Controller.
variable "load_balancer_controller_role_name" {
  description = "IAM role name for AWS Load Balancer Controller."
  type        = string
}

# IAM role name for External Secrets Operator.
variable "external_secrets_role_name" {
  description = "IAM role name for External Secrets Operator."
  type        = string
}

# Explicit Secrets Manager ARNs that ESO is allowed to read.
variable "external_secrets_secret_arns" {
  description = "Application secret ARNs accessible to External Secrets Operator."
  type        = list(string)

  validation {
    condition     = length(var.external_secrets_secret_arns) == 3
    error_message = "Exactly three application secret ARNs must be provided."
  }
}
