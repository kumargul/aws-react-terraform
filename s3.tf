resource "aws_s3_bucket" "site_bucket" {
  bucket = local.s3_bucket_name
  tags   = var.tags


  force_destroy = false
}


resource "aws_s3_bucket_versioning" "site_versioning" {
  bucket = aws_s3_bucket.site_bucket.id
  versioning_configuration {
    status = var.enable_versioning ? "Enabled" : "Suspended"
  }
}


resource "aws_s3_bucket_public_access_block" "block_public" {
  bucket = aws_s3_bucket.site_bucket.id


  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


// Create OAI for CloudFront to access the bucket
resource "aws_cloudfront_origin_access_identity" "oai" {
  comment = "OAI for ${local.fqdn}"
}


// bucket policy to allow CloudFront OAI
data "aws_iam_policy_document" "s3_policy" {
  statement {
    sid = "AllowCloudFrontServicePrincipalReadOnly"
    principals {
      type        = "AWS"
      identifiers = [aws_cloudfront_origin_access_identity.oai.iam_arn]
    }


    actions = [
      "s3:GetObject",
      "s3:ListBucket"
    ]


    resources = [
      aws_s3_bucket.site_bucket.arn,
      "${aws_s3_bucket.site_bucket.arn}/*",
    ]
  }
}


resource "aws_s3_bucket_policy" "site_policy" {
  bucket = aws_s3_bucket.site_bucket.id
  policy = data.aws_iam_policy_document.s3_policy.json
}