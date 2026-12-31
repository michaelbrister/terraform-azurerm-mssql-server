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
    condition     = local.name == "${local.caf_prefix}-orders-dev" && local.tags.Environment == "dev"
    error_message = "Unexpected name or tags."
  }
}
run "invalid_entra_administrator" {
  command = plan
  variables { entra_administrator = { login_username = "admins", object_id = "bad" } }
  expect_failures = [var.entra_administrator]
}

run "private_endpoint_requires_network" {
  command = plan
  variables { private_endpoint_enabled = true }
  expect_failures = [var.private_endpoint_subnet_id, var.private_dns_zone_ids]
}
