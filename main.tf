resource "azurerm_automation_variable_int" "automation_variable_ints" {
  for_each = var.automation_variable_ints

  automation_account_name = each.value.automation_account_name
  name                    = each.value.name
  resource_group_name     = each.value.resource_group_name
  description             = each.value.description
  encrypted               = each.value.encrypted
  value                   = each.value.value

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

