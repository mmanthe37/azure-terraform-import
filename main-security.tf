# =============================================================================
# SECURITY - Key Vaults, Managed Identities
# =============================================================================

# --- Key Vaults ---

module "keyvault_eastus2" {
  source  = "Azure/avm-res-keyvault-vault/azurerm"
  version = "~> 0.10"

  name                = "m37-keyvault"
  location            = var.primary_location
  resource_group_name = var.resource_group_name
  tenant_id           = var.tenant_id

  tags = var.tags
}

module "keyvault_eastus" {
  source  = "Azure/avm-res-keyvault-vault/azurerm"
  version = "~> 0.10"

  name                = "m37keyvault"
  location            = var.secondary_location
  resource_group_name = var.resource_group_name
  tenant_id           = var.tenant_id

  tags = var.tags
}

# --- Managed Identities ---

module "identity_mmanthe37" {
  source  = "Azure/avm-res-managedidentity-userassignedidentity/azurerm"
  version = "~> 0.5"

  name                = "mmanthe37-managed-id"
  location            = var.primary_location
  resource_group_name = var.resource_group_name

  tags = var.tags
}

module "identity_runtime" {
  source  = "Azure/avm-res-managedidentity-userassignedidentity/azurerm"
  version = "~> 0.5"

  name                = "m37-runtime-mi"
  location            = var.secondary_location
  resource_group_name = var.resource_group_name

  tags = var.tags
}

module "identity_cicd" {
  source  = "Azure/avm-res-managedidentity-userassignedidentity/azurerm"
  version = "~> 0.5"

  name                = "m37-cicd-mi"
  location            = var.secondary_location
  resource_group_name = var.resource_group_name

  tags = var.tags
}
