# terraform-cloudflare-pages

Terraform module for a Cloudflare Pages project with its canonical domain, optional alias domains (e.g. `www`), and proxied DNS CNAMEs.

Hugo (or other static) builds are expected to run in GitHub Actions and publish via the `cloudflare/pages-action` deployment hook — Cloudflare's own build pipeline is not used. `build_config` is intentionally omitted.

## Usage

### Single subdomain

```hcl
module "pages" {
  source  = "app.terraform.io/gridwatch/pages/cloudflare"
  version = "1.0.0"

  account_id = var.cloudflare_account_id
  name       = "my-project"
  domain     = "docs.example.com"
  zone_id    = var.cloudflare_zone_id
}
```

### Apex + www

```hcl
module "pages" {
  source  = "app.terraform.io/gridwatch/pages/cloudflare"
  version = "1.0.0"

  account_id = var.cloudflare_account_id
  name       = "marketing-site"
  domain     = "example.com"
  aliases    = ["www.example.com"]
  zone_id    = var.cloudflare_zone_id
}
```

<!-- BEGIN_TF_DOCS -->
### Inputs

| Name | Description | Type | Required |
|------|-------------|------|:--------:|
| account_id | Cloudflare account ID | `string` | yes |
| domain | Canonical hostname for the Pages project (e.g. example.com). | `string` | yes |
| name | Cloudflare Pages project name. | `string` | yes |
| zone_id | Cloudflare zone ID for the DNS CNAMEs. | `string` | yes |
| aliases | Additional hostnames (e.g. `www.example.com`) to attach as Pages domains with proxied CNAMEs. | `list(string)` | no |
| production_branch | Production branch for the Pages project. | `string` | no |
| proxied | Whether the DNS CNAMEs are proxied through Cloudflare. | `bool` | no |
| ttl | TTL for DNS CNAMEs. 1 means automatic when proxied. | `number` | no |

### Outputs

| Name | Description |
|------|-------------|
| aliases | Alias domains attached to the Pages project. |
| domain | Canonical domain attached to the Pages project. |
| project | Curated subset of the cloudflare_pages_project resource. Excludes deprecated `deployment_configs.{preview,production}.usage_model` to keep callers warning-free; surface additional fields here when needed. |
| project_name | Cloudflare Pages project name. |
| subdomain | Cloudflare Pages auto-generated subdomain (e.g. my-project.pages.dev). |
<!-- END_TF_DOCS -->
