provider "azurerm" {
  features {}
}
module "example" {
  source                     = "../.."
  workload                   = "orders"
  environment                = "dev"
  resource_group_name        = "rg-orders"
  location                   = "eastus"
  entra_administrator        = { login_username = "sql-admins", object_id = "22222222-2222-4222-8222-222222222222" }
  private_endpoint_enabled   = true
  private_endpoint_subnet_id = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Network/virtualNetworks/vnet-orders/subnets/endpoints"
  private_dns_zone_ids       = ["/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Network/privateDnsZones/privatelink.database.windows.net"]
  monitoring                 = { activity_alerts = { server-delete = { operation_name = "Microsoft.Sql/servers/delete" } } }
}
