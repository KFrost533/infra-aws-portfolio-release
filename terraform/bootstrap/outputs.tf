output "github_oidc_provider_arn" {
  description = "GitHub Actions OIDC provider ARN to use in terraform/main."
  value       = module.iam.github_oidc_provider_arn
}

output "aws_account_id" {
  description = "Set as the GitHub Actions AWS_ACCOUNT_ID and DESTROY_AWS_ACCOUNT_ID variables."
  value       = data.aws_caller_identity.current.account_id
}
