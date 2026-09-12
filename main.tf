locals {
  aliases = toset(var.aliases)
}

# Hugo (or other static) builds run in GitHub Actions and publish to Cloudflare
# Pages via the `cloudflare/pages-action` deployment hook — Cloudflare's own
# build pipeline is not used. `build_config` is intentionally omitted.
# see https://registry.terraform.io/providers/cloudflare/cloudflare/5.25.0/docs/resources/pages_project
resource "cloudflare_pages_project" "main" {
  account_id        = var.account_id
  name              = var.name
  production_branch = var.production_branch
}

# see https://registry.terraform.io/providers/cloudflare/cloudflare/5.25.0/docs/resources/pages_domain
resource "cloudflare_pages_domain" "canonical" {
  account_id   = var.account_id
  name         = var.domain
  project_name = cloudflare_pages_project.main.name
}

# see https://registry.terraform.io/providers/cloudflare/cloudflare/5.25.0/docs/resources/dns_record
resource "cloudflare_dns_record" "canonical" {
  content = cloudflare_pages_project.main.subdomain
  name    = var.domain
  proxied = var.proxied
  ttl     = var.ttl
  type    = "CNAME"
  zone_id = var.zone_id
}

# see https://registry.terraform.io/providers/cloudflare/cloudflare/5.25.0/docs/resources/pages_domain
resource "cloudflare_pages_domain" "aliases" {
  for_each = local.aliases

  account_id   = var.account_id
  name         = each.value
  project_name = cloudflare_pages_project.main.name
}

# see https://registry.terraform.io/providers/cloudflare/cloudflare/5.25.0/docs/resources/dns_record
resource "cloudflare_dns_record" "aliases" {
  for_each = local.aliases

  content = cloudflare_pages_project.main.subdomain
  name    = each.value
  proxied = var.proxied
  ttl     = var.ttl
  type    = "CNAME"
  zone_id = var.zone_id
}
