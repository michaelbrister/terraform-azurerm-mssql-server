resource "azurerm_mssql_server" "this" {
  name                          = local.name
  location                      = var.location
  resource_group_name           = var.resource_group_name
  version                       = "12.0"
  minimum_tls_version           = "1.2"
  public_network_access_enabled = false
  tags                          = local.tags

  azuread_administrator {
    login_username              = var.entra_administrator.login_username
    object_id                   = var.entra_administrator.object_id
    tenant_id                   = var.entra_administrator.tenant_id
    azuread_authentication_only = true
  }
}
