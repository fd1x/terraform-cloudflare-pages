output "project" {
  description = "The full cloudflare_pages_project resource. Use .subdomain for the pages.dev subdomain."
  value       = cloudflare_pages_project.main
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
