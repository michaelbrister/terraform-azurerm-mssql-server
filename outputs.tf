output "id" {
  description = "Id."
  value       = azurerm_mssql_server.this.id
}
output "name" {
  description = "Name."
  value       = azurerm_mssql_server.this.name
}
output "fully_qualified_domain_name" {
  description = "Fully qualified domain name."
  value       = azurerm_mssql_server.this.fully_qualified_domain_name
}
output "private_endpoint_id" {
  description = "Private endpoint id."
  value       = one(module.private_endpoint[*].id)
}
output "activity_alert_ids" {
  description = "Activity alert ids."
  value       = { for k, v in module.activity_alert : k => v.id }
}
