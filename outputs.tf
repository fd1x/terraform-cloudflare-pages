output "project" {
  description = "Curated subset of the cloudflare_pages_project resource. Excludes deprecated `deployment_configs.{preview,production}.usage_model` to keep callers warning-free; surface additional fields here when needed."
  value = {
    id         = cloudflare_pages_project.main.id
    name       = cloudflare_pages_project.main.name
    subdomain  = cloudflare_pages_project.main.subdomain
    created_on = cloudflare_pages_project.main.created_on
    domains    = cloudflare_pages_project.main.domains
  }
}

output "project_name" {
  description = "Cloudflare Pages project name."
  value       = cloudflare_pages_project.main.name
}

output "domain" {
  description = "Canonical domain attached to the Pages project."
  value       = cloudflare_pages_domain.canonical.name
}

output "aliases" {
  description = "Alias domains attached to the Pages project."
  value       = [for a in cloudflare_pages_domain.aliases : a.name]
}

output "subdomain" {
  description = "Cloudflare Pages auto-generated subdomain (e.g. my-project.pages.dev)."
  value       = cloudflare_pages_project.main.subdomain
}
