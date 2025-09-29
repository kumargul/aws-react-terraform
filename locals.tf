locals {
  fqdn           = length(trimspace(var.subdomain)) > 0 ? "${var.subdomain}.${var.domain_name}" : var.domain_name
  s3_bucket_name = replace(lower("react-${var.domain_name}"), ".", "-")
}