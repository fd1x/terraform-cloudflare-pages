variable "account_id" {
  description = "Cloudflare account ID"
  type        = string
}

variable "aliases" {
  default     = []
  description = "Additional hostnames (e.g. `www.example.com`) to attach as Pages domains, with CNAMEs that follow `proxied`."
  type        = list(string)

  validation {
    condition     = alltrue([for alias in var.aliases : length(alias) <= 253 && can(regex("^([a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?\\.)+[a-z]([a-z0-9-]{0,61}[a-z0-9])?$", alias))])
    error_message = "Every alias must be a lowercase hostname such as www.example.com, without scheme, path, port or trailing dot."
  }
}

variable "domain" {
  description = "Canonical hostname for the Pages project (e.g. example.com)."
  type        = string

  validation {
    condition     = length(var.domain) <= 253 && can(regex("^([a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?\\.)+[a-z]([a-z0-9-]{0,61}[a-z0-9])?$", var.domain))
    error_message = "domain must be a lowercase hostname such as example.com, without scheme, path, port or trailing dot."
  }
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
  description = "TTL for DNS CNAMEs in seconds: 1 (automatic), or 60 to 86400 when proxied is false. Proxied records always use 1. The floor is 60, which every Cloudflare plan accepts, so a ttl that passes plan cannot fail at apply; the 30-second minimum of Enterprise zones is deliberately not offered."
  type        = number

  validation {
    condition     = floor(var.ttl) == var.ttl && (var.ttl == 1 || (var.ttl >= 60 && var.ttl <= 86400))
    error_message = "ttl must be 1 (automatic) or a whole number of seconds from 60 to 86400."
  }

  validation {
    condition     = !var.proxied || var.ttl == 1
    error_message = "ttl must be 1 when proxied is true; Cloudflare sets proxied records to automatic."
  }
}

variable "zone_id" {
  description = "Cloudflare zone ID for the DNS CNAMEs."
  type        = string
}
