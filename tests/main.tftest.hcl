# Runs against a mocked provider: no Cloudflare credentials, nothing is created.

mock_provider "cloudflare" {
  mock_resource "cloudflare_pages_project" {
    defaults = {
      subdomain = "example-site.pages.dev"
    }
  }
}

variables {
  account_id = "test-account"
  domain     = "example.com"
  name       = "example-site"
  zone_id    = "00000000000000000000000000000000"
}

run "canonical_domain" {
  assert {
    condition     = cloudflare_pages_domain.canonical.name == "example.com"
    error_message = "The canonical domain should be attached to the project."
  }

  assert {
    condition     = cloudflare_dns_record.canonical.content == "example-site.pages.dev" && cloudflare_dns_record.canonical.proxied
    error_message = "The canonical CNAME should point at the pages.dev subdomain and be proxied."
  }

  assert {
    condition     = length(cloudflare_pages_domain.aliases) == 0
    error_message = "No alias domains should be created by default."
  }
}

run "aliases" {
  variables {
    aliases = ["www.example.com", "www.example.com"]
  }

  assert {
    condition     = output.aliases == ["www.example.com"]
    error_message = "Duplicate aliases should collapse into one domain."
  }

  assert {
    condition     = cloudflare_dns_record.aliases["www.example.com"].type == "CNAME"
    error_message = "Every alias should get a CNAME."
  }
}

run "unproxied_ttl" {
  command = plan

  variables {
    proxied = false
    ttl     = 300
  }

  assert {
    condition     = cloudflare_dns_record.canonical.ttl == 300
    error_message = "An unproxied record should take the given ttl."
  }
}

run "rejects_domain_with_scheme" {
  command = plan

  variables {
    domain = "https://example.com"
  }

  expect_failures = [
    var.domain,
  ]
}

run "rejects_uppercase_domain" {
  command = plan

  variables {
    domain = "Example.com"
  }

  expect_failures = [
    var.domain,
  ]
}

run "rejects_ttl_out_of_range" {
  command = plan

  variables {
    proxied = false
    ttl     = 30
  }

  expect_failures = [
    var.ttl,
  ]
}

run "rejects_ttl_when_proxied" {
  command = plan

  variables {
    ttl = 300
  }

  expect_failures = [
    var.ttl,
  ]
}

run "accepts_subdomain_and_lowest_ttl" {
  command = plan

  variables {
    domain  = "docs.example.com"
    proxied = false
    ttl     = 60
  }
}

run "rejects_domain_with_trailing_dot" {
  command = plan

  variables {
    domain = "example.com."
  }

  expect_failures = [
    var.domain,
  ]
}

run "rejects_domain_with_port" {
  command = plan

  variables {
    domain = "example.com:8443"
  }

  expect_failures = [
    var.domain,
  ]
}

run "rejects_ip_address_domain" {
  command = plan

  variables {
    domain = "192.168.1.1"
  }

  expect_failures = [
    var.domain,
  ]
}

run "rejects_alias_with_scheme" {
  command = plan

  variables {
    aliases = ["https://www.example.com"]
  }

  expect_failures = [
    var.aliases,
  ]
}

run "rejects_ttl_above_range" {
  command = plan

  variables {
    proxied = false
    ttl     = 86401
  }

  expect_failures = [
    var.ttl,
  ]
}

run "rejects_fractional_ttl" {
  command = plan

  variables {
    proxied = false
    ttl     = 1.5
  }

  expect_failures = [
    var.ttl,
  ]
}

run "example_basic_plans" {
  command = plan

  module {
    source = "./examples/basic"
  }

  variables {
    account_id = "test-account"
    zone_id    = "00000000000000000000000000000000"
  }
}
