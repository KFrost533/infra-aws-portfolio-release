terraform {
  required_version = ">= 1.10.0"

  backend "s3" {
    bucket       = "tf-kfrost533"
    key          = "portfolio-bootstrap/terraform.tfstate"
    region       = "ap-southeast-2"
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      Project     = local.shared.project_name
      Environment = local.shared.environment
      ManagedBy   = "Terraform"
    }
  }
}

data "aws_caller_identity" "current" {}

module "s3" {
  source = "./modules/s3"

  portfolio_bucket_name = var.portfolio_bucket_name
}

module "iam" {
  source = "./modules/iam"
}
