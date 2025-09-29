# Request ACM certificate in us-east-1 (CloudFront requirement)
resource "aws_acm_certificate" "cert" {
  provider          = aws.use1
  domain_name       = local.fqdn
  validation_method = "DNS"
  tags              = var.tags


  lifecycle {
    create_before_destroy = true
  }
}


// If using Route53 create validation records automatically
resource "aws_route53_record" "cert_validation" {
  count   = var.use_route53 ? length(aws_acm_certificate.cert.domain_validation_options) : 0
  zone_id = aws_route53_zone.primary.zone_id
  name    = aws_acm_certificate.cert.domain_validation_options[count.index].resource_record_name
  type    = aws_acm_certificate.cert.domain_validation_options[count.index].resource_record_type
  records = [aws_acm_certificate.cert.domain_validation_options[count.index].resource_record_value]
  ttl     = 60
}


resource "aws_acm_certificate_validation" "cert_validation_complete" {
  provider                = aws.use1
  certificate_arn         = aws_acm_certificate.cert.arn
  validation_record_fqdns = var.use_route53 ? [for r in aws_route53_record.cert_validation : r.fqdn] : []
  depends_on              = var.use_route53 ? [aws_route53_record.cert_validation] : []
}