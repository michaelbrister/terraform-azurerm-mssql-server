mock_provider "azurerm" {}
variables {
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
  entra_administrator = { login_username = "sql-admins", object_id = "22222222-2222-4222-8222-222222222222" }
}
run "defaults" {
  command = plan
  assert {
    condition     = azurerm_mssql_server.this.azuread_administrator[0].azuread_authentication_only && !azurerm_mssql_server.this.public_network_access_enabled && output.private_endpoint_id == null
    error_message = "Check defaults configuration."
  }
}
run "complete" {
  command = plan
  variables {
    private_endpoint_enabled   = true
    private_endpoint_subnet_id = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Network/virtualNetworks/vnet-orders/subnets/endpoints"
    private_dns_zone_ids       = ["/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Network/privateDnsZones/privatelink.database.windows.net"]
    monitoring                 = { activity_alerts = { server-delete = { operation_name = "Microsoft.Sql/servers/delete" } } }
  }
  assert {
    condition     = length(module.private_endpoint) == 1 && length(output.activity_alert_ids) == 1
    error_message = "Check complete configuration."
  }
}
