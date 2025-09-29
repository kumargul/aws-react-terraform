variable "aws_region" {
  description = "Primary AWS region (where S3 / CloudFront control plane resources live)."
  type        = string
  default     = "ap-southeast-2"
}


variable "domain_name" {
  description = "Root domain to use (e.g. example.com)."
  type        = string
}


variable "subdomain" {
  description = "Subdomain to use (e.g. www). Leave empty to use root domain."
  type        = string
  default     = "www"
}


variable "use_route53" {
  description = "If true, Terraform will create a Route53 hosted zone and records. If false, you'll need to add DNS records manually at Hostinger."
  type        = bool
  default     = true
}


variable "enable_versioning" {
  description = "Enable S3 bucket versioning."
  type        = bool
  default     = true
}


variable "tags" {
  type = map(string)
  default = {
    Project = "react-static-site"
    Owner   = "devops"
  }
}