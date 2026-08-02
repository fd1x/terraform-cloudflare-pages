variable "account_id" {
  description = "Cloudflare account ID"
  type        = string
}

variable "aliases" {
  default     = []
  description = "Additional hostnames (e.g. `www.example.com`) to attach as Pages domains with proxied CNAMEs."
  type        = list(string)
}

variable "domain" {
  description = "Canonical hostname for the Pages project (e.g. example.com)."
  type        = string
}

variable "name" {
  description = "Cloudflare Pages project name."
  type        = string
}

variable "production_branch" {
  default     = "main"
  description = "Production branch for the Pages project."
  type        = string
}

variable "proxied" {
  default     = true
  description = "Whether the DNS CNAMEs are proxied through Cloudflare."
  type        = bool
}

variable "ttl" {
  default     = 1
  description = "TTL for DNS CNAMEs. 1 means automatic when proxied."
  type        = number
}

variable "zone_id" {
  description = "Cloudflare zone ID for the DNS CNAMEs."
  type        = string
}
