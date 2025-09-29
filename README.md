# aws-react-terraform

Terraform module to deploy a static React app on AWS using S3, CloudFront, and optionally Route53 for DNS.

## Features

- Creates an S3 bucket for static site hosting.
- Configures CloudFront distribution for global CDN and HTTPS.
- Optionally provisions Route53 hosted zone and DNS records.
- Supports ACM certificate validation (DNS, with Route53 or manual).
- S3 bucket versioning and public access blocking.
- Parameterized for domain, subdomain, tags, and more.

## Usage

```hcl
module "react_site" {
  source        = "./aws-react-terraform"
  domain_name   = "example.com"
  subdomain     = "www"
  use_route53   = true
  enable_versioning = true
  tags = {
    Project = "react-static-site"
    Owner   = "devops"
  }
}
```

After applying, upload your React build files to the S3 bucket shown in the outputs.

## Prerequisites

- AWS account with permissions for S3, CloudFront, ACM, and Route53.
- Terraform >= 1.3.0.

## Inputs

| Variable           | Description                                      | Default           |
|--------------------|--------------------------------------------------|-------------------|
| aws_region         | Primary AWS region                               | ap-southeast-2    |
| domain_name        | Root domain (e.g. example.com)                   | —                 |
| subdomain          | Subdomain (e.g. www)                             | www               |
| use_route53        | Create Route53 zone and records                  | true              |
| enable_versioning  | Enable S3 bucket versioning                      | true              |
| tags               | Map of tags applied to resources                 | see variables.tf  |

## Outputs

| Output                | Description                                      |
|-----------------------|--------------------------------------------------|
| s3_bucket_name        | S3 bucket name                                   |
| cloudfront_domain     | CloudFront distribution domain                   |
| site_url              | Full site URL (https)                            |
| route53_nameservers   | Nameservers for Route53 (if enabled)             |
| acm_validation_records| ACM DNS validation records (if manual DNS)       |

## Deployment

1. Initialize and apply Terraform:

   ```sh
   terraform init
   terraform apply
   ```

2. Upload your React build files to the S3 bucket:

   ```sh
   aws s3 sync build/ s3://<s3_bucket_name>
   ```

3. If not using Route53, add ACM validation CNAMEs to your DNS provider.

## Notes

- For HTTPS, ACM certificates must be in `us-east-1` for CloudFront.
- Restrict S3 and CloudFront access as needed for production.
- Route53 is optional; set `use_route53 = false` to manage DNS manually.

## License

MIT or your organization’s standard license.
