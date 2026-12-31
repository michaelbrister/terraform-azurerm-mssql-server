provider "azurerm" {
  features {}
}
module "example" {
  source              = "../.."
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
  entra_administrator = { login_username = "sql-admins", object_id = "22222222-2222-4222-8222-222222222222" }
}
