terraform {
  required_version = ">= 1.3.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
provider "aws" {
  region = var.aws_region
}


# ACM for CloudFront must be in us-east-1
provider "aws" {
  alias  = "use1"
  region = "us-east-1"
}