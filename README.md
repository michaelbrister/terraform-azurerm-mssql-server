# Azure SQL logical server

See [basic](examples/basic) and [complete](examples/complete) for runnable configurations with placeholder IDs. Replace sample names and IDs before use.

Entra-only authentication, TLS 1.2 minimum and public access disabled. No SQL password is created. Use a unique server name. Supply an external network path or enable the endpoint with a linked privatelink.database.windows.net zone. Pass the server ID to terraform-azurerm-mssql-database. Configure database users and permissions separately. The optional endpoint and activity alerts require the private-endpoint and monitor-activity-log-alert modules pinned to GitHub release v0.1.0.

## Usage

Place the calling root beside this module, configure AzureRM there and replace the sample values.

```hcl
module "mssql_server" {
  source              = "../terraform-azurerm-mssql-server"
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
  entra_administrator = { login_username = "sql-admins", object_id = "22222222-2222-4222-8222-222222222222" }
}
```

## Module checks

Run `make docs` after changing the interface. Run `make check` for formatting, validation, TFLint, mocked tests, documentation drift and a Trivy configuration scan. Run `make test-integration` for the provider-backed mock suite. See the CI workflow for tool versions.


<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_activity_alert"></a> [activity\_alert](#module\_activity\_alert) | git::https://github.com/michaelbrister/terraform-azurerm-monitor-activity-log-alert.git | v0.1.0 |
| <a name="module_private_endpoint"></a> [private\_endpoint](#module\_private\_endpoint) | git::https://github.com/michaelbrister/terraform-azurerm-private-endpoint.git | v0.1.0 |

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_mssql_server.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/mssql_server) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_enable_default_tags"></a> [enable\_default\_tags](#input\_enable\_default\_tags) | When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags. | `bool` | `true` | no |
| <a name="input_entra_administrator"></a> [entra\_administrator](#input\_entra\_administrator) | Entra user or group administering SQL. Prefer a group. | `object({ login_username = string, object_id = string, tenant_id = optional(string) })` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod). | `string` | n/a | yes |
| <a name="input_instance"></a> [instance](#input\_instance) | Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01). | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | Azure region for the resource. | `string` | n/a | yes |
| <a name="input_location_short"></a> [location\_short](#input\_location\_short) | Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter. | `string` | `null` | no |
| <a name="input_monitoring"></a> [monitoring](#input\_monitoring) | Optional administrative activity alerts for this server. | <pre>object({<br/>    enabled          = optional(bool, true)<br/>    action_group_ids = optional(list(string), [])<br/>    activity_alerts = optional(map(object({<br/>      operation_name   = string<br/>      enabled          = optional(bool, true)<br/>      status           = optional(string)<br/>      action_group_ids = optional(list(string))<br/>    })), {})<br/>  })</pre> | `{}` | no |
| <a name="input_name_override"></a> [name\_override](#input\_name\_override) | Explicit resource name. Retain the sql- prefix. | `string` | `null` | no |
| <a name="input_private_dns_zone_ids"></a> [private\_dns\_zone\_ids](#input\_private\_dns\_zone\_ids) | Private DNS zone IDs for the endpoint. Supply at least one when enabled. | `list(string)` | `[]` | no |
| <a name="input_private_endpoint_enabled"></a> [private\_endpoint\_enabled](#input\_private\_endpoint\_enabled) | Create a private endpoint and its private DNS zone group. | `bool` | `false` | no |
| <a name="input_private_endpoint_subnet_id"></a> [private\_endpoint\_subnet\_id](#input\_private\_endpoint\_subnet\_id) | Subnet ID for the private endpoint. Required when enabled. | `string` | `null` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Existing resource group that owns the resource. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of resource tags to apply to the resources. Overrides default tags on matching keys. | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | Short workload or application name used in CAF naming (sql-<workload>-<environment>[-<location\_short>][-<instance>]). | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_activity_alert_ids"></a> [activity\_alert\_ids](#output\_activity\_alert\_ids) | Activity alert ids. |
| <a name="output_fully_qualified_domain_name"></a> [fully\_qualified\_domain\_name](#output\_fully\_qualified\_domain\_name) | Fully qualified domain name. |
| <a name="output_id"></a> [id](#output\_id) | Id. |
| <a name="output_name"></a> [name](#output\_name) | Name. |
| <a name="output_private_endpoint_id"></a> [private\_endpoint\_id](#output\_private\_endpoint\_id) | Private endpoint id. |
<!-- END_TF_DOCS -->