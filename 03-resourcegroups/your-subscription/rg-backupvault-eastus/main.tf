module "naming" {
  source  = "Azure/naming/azurerm"
  version = "~> 0.4.0"

  suffix = ["backupvault-${local.location}"]
}

module "rg" {
  source  = "Azure/avm-res-resources-resourcegroup/azurerm"
  version = "~> 0.2.0"

  # Required:
  location = local.location
  name     = module.naming.resource_group.name

  # Optional:
  lock = {
    kind = "CanNotDelete"
    name = "RG delete protection"
  }

  role_assignments = {
    /* Follow module documentation for role assignments */
  }

  tags = {
    Environment = "Non-Prod"
    /* Your other tagging conventions */
  }
}
