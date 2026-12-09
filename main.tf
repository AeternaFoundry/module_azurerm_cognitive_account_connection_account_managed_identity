resource "azurerm_cognitive_account_connection_account_managed_identity" "cognitive_account_connection_account_managed_identities" {
  for_each = var.cognitive_account_connection_account_managed_identities

  category             = each.value.category
  cognitive_account_id = each.value.cognitive_account_id
  metadata             = each.value.metadata
  name                 = each.value.name
  target               = each.value.target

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

