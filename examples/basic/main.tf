# Creates a Pages project served at example.com and www.example.com.
# The Cloudflare provider reads its API token from CLOUDFLARE_API_TOKEN.

terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = ">= 5.28.1, < 6.0.0"
    }
  }

  required_version = ">= 1.16.0, < 2.0.0"
}

provider "cloudflare" {}

variable "account_id" {
  description = "Cloudflare account ID"
  type        = string
}

variable "zone_id" {
  description = "Cloudflare zone ID of example.com"
  type        = string
}

module "pages" {
  source = "../.."

  account_id = var.account_id
  aliases    = ["www.example.com"]
  domain     = "example.com"
  name       = "example-site"
  zone_id    = var.zone_id
}

output "subdomain" {
  description = "pages.dev subdomain to upload to with wrangler pages deploy"
  value       = module.pages.subdomain
}
