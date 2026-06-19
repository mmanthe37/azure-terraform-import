# =============================================================================
# INTEGRATION - Logic Apps, API Connections
# =============================================================================

# --- Logic Apps ---

module "logic_id_governance" {
  source  = "Azure/avm-res-logic-workflow/azurerm"
  version = "~> 0.1"

  name                = "id-governance"
  location            = var.primary_location
  resource_group_name = var.resource_group_name
  resource_group_id   = local.resource_group_id

  tags = var.tags
}

module "logic_cost" {
  source  = "Azure/avm-res-logic-workflow/azurerm"
  version = "~> 0.1"

  name                = "cost"
  location            = var.primary_location
  resource_group_name = var.resource_group_name
  resource_group_id   = local.resource_group_id

  tags = var.tags
}

module "logic_external_https" {
  source  = "Azure/avm-res-logic-workflow/azurerm"
  version = "~> 0.1"

  name                = "m37-external-https"
  location            = var.primary_location
  resource_group_name = var.resource_group_name
  resource_group_id   = local.resource_group_id

  tags = var.tags
}

# --- API Connections (AVM) ---

module "connection_arm" {
  source  = "Azure/avm-res-web-connection/azurerm"
  version = "~> 0.1"

  name                = "arm"
  resource_group_name = var.resource_group_name
  managed_api_id      = "/subscriptions/${var.subscription_id}/providers/Microsoft.Web/locations/${var.primary_location}/managedApis/arm"

  tags = var.tags
}

module "connection_office365" {
  source  = "Azure/avm-res-web-connection/azurerm"
  version = "~> 0.1"

  name                = "office365"
  resource_group_name = var.resource_group_name
  managed_api_id      = "/subscriptions/${var.subscription_id}/providers/Microsoft.Web/locations/${var.primary_location}/managedApis/office365"

  tags = var.tags
}

# --- Event Grid System Topics (no AVM - native azurerm) ---

resource "azurerm_eventgrid_system_topic" "storage_mmanthe37" {
  name                   = "mmanthe37-6730771b-b436-4eaf-869c-3fee91d66505"
  resource_group_name    = var.resource_group_name
  location               = var.primary_location
  source_arm_resource_id = module.storage_mmanthe37.resource_id
  topic_type             = "Microsoft.Storage.StorageAccounts"

  tags = var.tags
}

resource "azurerm_eventgrid_system_topic" "storage_funcapp" {
  name                   = "m37studentsubscriptbf7c-b9a0ad14-b693-4d42-a230-fc30511f5ec1"
  resource_group_name    = var.resource_group_name
  location               = var.primary_location
  source_arm_resource_id = module.storage_funcapp.resource_id
  topic_type             = "Microsoft.Storage.StorageAccounts"

  tags = var.tags
}

resource "azurerm_eventgrid_system_topic" "storage_tfstate" {
  name                   = "mmanthe37tfstate-61e5b420-ff48-4082-9634-cb21afeb76d9"
  resource_group_name    = var.resource_group_name
  location               = var.secondary_location
  source_arm_resource_id = module.storage_tfstate.resource_id
  topic_type             = "Microsoft.Storage.StorageAccounts"

  tags = var.tags
}
