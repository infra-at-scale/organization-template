resource "azurerm_role_definition" "custom_role" {
  for_each = local.custom_roles

  # Required:
  name  = each.value.roleName
  scope = local.scope_id

  # Optional:
  assignable_scopes = each.value.assignableScopes
  description       = each.value.description

  permissions {
    actions          = each.value.permissions[0].actions
    data_actions     = each.value.permissions[0].dataActions
    not_actions      = each.value.permissions[0].notActions
    not_data_actions = each.value.permissions[0].notDataActions
  }
}
