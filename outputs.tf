output "s3_bucket_name" {
  value = aws_s3_bucket.site_bucket.id
}


output "cloudfront_domain" {
  value = aws_cloudfront_distribution.cdn.domain_name
}


output "site_url" {
  value = "https://${local.fqdn}"
}


output "route53_nameservers" {
  value = var.use_route53 ? aws_route53_zone.primary.name_servers : []
}


output "acm_validation_records" {
  description = "CNAME records for ACM DNS validation (if you are not using Route53 add these to Hostinger)"
  value       = var.use_route53 ? [] : aws_acm_certificate.cert.domain_validation_options
}