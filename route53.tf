resource "aws_route53_zone" "primary" {
  count = var.use_route53 ? 1 : 0
  name  = var.domain_name
  tags  = var.tags
}


# CloudFront alias record (requires Route53)
resource "aws_route53_record" "cdn_alias" {
  count   = var.use_route53 ? 1 : 0
  zone_id = aws_route53_zone.primary.zone_id
  name    = local.fqdn
  type    = "A"


  alias {
    name                   = aws_cloudfront_distribution.cdn.domain_name
    zone_id                = aws_cloudfront_distribution.cdn.hosted_zone_id
    evaluate_target_health = false
  }
}