# terraform-cloudflare-pages

> Terraform module for a Cloudflare Pages project with its canonical domain, optional alias domains (for example, `www`), and proxied DNS CNAMEs.

## Table of Contents

<!-- TOC -->
- [terraform-cloudflare-pages](#terraform-cloudflare-pages)
  - [Table of Contents](#table-of-contents)
  - [Requirements](#requirements)
    - [Development requirements](#development-requirements)
  - [Usage](#usage)
    - [Single subdomain](#single-subdomain)
    - [Apex and `www`](#apex-and-www)
    - [Inputs](#inputs)
    - [Outputs](#outputs)
  - [Notes](#notes)
    - [Overview](#overview)
  - [Author Information](#author-information)
  - [License](#license)
<!-- TOC -->

## Requirements

- Terraform `v1.16.0` or [newer](https://developer.hashicorp.com/terraform/install), below `v2.0.0`.
- Cloudflare provider `v5.28.1` or [newer](https://registry.terraform.io/providers/cloudflare/cloudflare/latest), below `v6.0.0`.
- A build outside Cloudflare, such as GitHub Actions, that uploads with `wrangler pages deploy`, for example through [`cloudflare/wrangler-action`](https://github.com/cloudflare/wrangler-action); see [Notes](#notes).

### Development requirements

- Task `v3.55.0` or [newer](https://taskfile.dev/docs/installation).
- Terraform `v1.16.0` or [newer](https://developer.hashicorp.com/terraform/install).
- `tflint` `v0.66.0` or [newer](https://github.com/terraform-linters/tflint), for `task lint`.
- Go `v1.27.0` or [newer](https://go.dev/dl/), for `task lint`.
- markdownlint-cli `v0.50.1` or [newer](https://github.com/igorshubovych/markdownlint-cli), for `task lint`.
- yamllint `v1.38.0` or [newer](https://github.com/adrienverge/yamllint), for `task lint`.
- terraform-docs `v0.25.1` or [newer](https://terraform-docs.io/user-guide/installation/), for `task terraform-docs`.
- Podman `v6.2.1` or [newer](https://podman.io/docs/installation), for `task checkov`.

## Usage

### Single subdomain

```hcl
module "pages" {
  source  = "fd1x/pages/cloudflare"
  version = "2.1.0"

  account_id = var.cloudflare_account_id
  name       = "my-project"
  domain     = "docs.example.com"
  zone_id    = var.cloudflare_zone_id
}
```

### Apex and `www`

```hcl
module "pages" {
  source  = "fd1x/pages/cloudflare"
  version = "2.1.0"

  account_id = var.cloudflare_account_id
  name       = "marketing-site"
  domain     = "example.com"
  aliases    = ["www.example.com"]
  zone_id    = var.cloudflare_zone_id
}
```

A runnable configuration is in [`examples/basic`](examples/basic).

<!-- BEGIN_TF_DOCS -->
### Inputs

| Name | Description | Type | Required |
|------|-------------|------|:--------:|
| account_id | Cloudflare account ID | `string` | yes |
| domain | Canonical hostname for the Pages project (e.g. example.com). | `string` | yes |
| name | Cloudflare Pages project name. | `string` | yes |
| zone_id | Cloudflare zone ID for the DNS CNAMEs. | `string` | yes |
| aliases | Additional hostnames (e.g. `www.example.com`) to attach as Pages domains, with CNAMEs that follow `proxied`. | `list(string)` | no |
| production_branch | Production branch for the Pages project. | `string` | no |
| proxied | Whether the DNS CNAMEs are proxied through Cloudflare. | `bool` | no |
| ttl | TTL for DNS CNAMEs in seconds: 1 (automatic), or 60 to 86400 when proxied is false. Proxied records always use 1. The floor is 60, which every Cloudflare plan accepts, so a ttl that passes plan cannot fail at apply; the 30-second minimum of Enterprise zones is deliberately not offered. | `number` | no |

### Outputs

| Name | Description |
|------|-------------|
| aliases | Alias domains attached to the Pages project. |
| domain | Canonical domain attached to the Pages project. |
| project | Curated subset of the cloudflare_pages_project resource. Excludes deprecated `deployment_configs.{preview,production}.usage_model` to keep callers warning-free; surface additional fields here when needed. |
| project_name | Cloudflare Pages project name. |
| subdomain | Cloudflare Pages auto-generated subdomain (e.g. my-project.pages.dev). |
<!-- END_TF_DOCS -->

## Notes

Hugo (or other static) builds are expected to run in GitHub Actions and upload with `wrangler pages deploy`, for example through `cloudflare/wrangler-action` (the older `cloudflare/pages-action` is deprecated) — Cloudflare's own build pipeline is not used. `build_config` is intentionally omitted.

### Overview

```mermaid
graph LR
    A["Module inputs"]:::src --> B["terraform-<br/>cloudflare-pages"]:::ws
    B --> C["Pages project"]:::res
    B --> D["Canonical domain<br/>+ aliases"]:::res
    B --> E["DNS records"]:::res

    classDef src fill:#1E3050,stroke:#8A9BB4,stroke-width:1px,color:#E8EEF7
    classDef ws fill:#1D6EF5,stroke:#7BA9FF,stroke-width:1px,color:#E8EEF7
    classDef res fill:#0F1A2E,stroke:#1F3352,stroke-width:1px,color:#C5D1E2
```

## Author Information

This module is maintained by the contributors listed on [GitHub](https://github.com/fd1x/terraform-cloudflare-pages/graphs/contributors).

## License

Licensed under the Apache License, Version 2.0 (the "License").

You may obtain a copy of the License at [apache.org/licenses/LICENSE-2.0](http://www.apache.org/licenses/LICENSE-2.0).

Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on an _"AS IS"_ basis, without WARRANTIES or conditions of any kind, either express or implied.

See the License for the specific language governing permissions and limitations under the License.

<!-- fd1x README format v1.6 -->
