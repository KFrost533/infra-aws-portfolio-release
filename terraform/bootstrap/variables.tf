variable "aws_region" {
  description = "AWS region used by the portfolio infrastructure and email parameter."
  type        = string
  default     = "ap-southeast-2"
}

variable "portfolio_bucket_name" {
  description = "S3 bucket managed by terraform/main."
  type        = string
  default     = "kfrost533-portfolio-s3"

  validation {
    condition     = var.portfolio_bucket_name != "tf-kfrost533"
    error_message = "The portfolio bucket must not be the Terraform state bucket."
  }
}
