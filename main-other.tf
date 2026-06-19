# =============================================================================
# OTHER - Container Registry, Power BI, Purview, SaaS, Dashboard
# =============================================================================

# --- Container Registry (AVM) ---

module "acr" {
  source  = "Azure/avm-res-containerregistry-registry/azurerm"
  version = "~> 0.5"

  name                = "m37acrreg"
  location            = var.secondary_location
  resource_group_name = var.resource_group_name

  sku                     = "Standard"
  admin_enabled           = true
  zone_redundancy_enabled = false

  tags = var.tags
}

# --- Power BI Dedicated (no AVM - native azurerm) ---

resource "azurerm_powerbi_embedded" "main" {
  name                = "powerblembedded37"
  resource_group_name = var.resource_group_name
  location            = var.primary_location
  sku_name            = "A1"
  administrators      = ["mmanthe37@live.seminolestate.edu"]
  mode                = "Gen2"

  tags = var.tags
}

# --- Purview (no AVM - native azurerm) ---

resource "azurerm_purview_account" "main" {
  name                = "m37-purview-resource"
  resource_group_name = var.resource_group_name
  location            = "westus"

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

# --- Dashboard (AVM available - using native for simplicity) ---

resource "azurerm_portal_dashboard" "main" {
  name                = "a3972ab9-8b78-497f-b030-306150233054-dashboard"
  resource_group_name = var.resource_group_name
  location            = var.primary_location
  dashboard_properties = jsonencode({
    lenses = {}
  })

  tags = var.tags
}

# --- SaaS Resource (no AVM - no native Terraform resource) ---
# Microsoft.SaaS/resources "m37-managed-entra" is a marketplace SaaS subscription.
# These are typically managed outside of Terraform. If import is needed, use azapi_resource.
