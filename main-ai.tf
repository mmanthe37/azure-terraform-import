# =============================================================================
# AI / COGNITIVE SERVICES
# =============================================================================

module "openai_funcapp" {
  source  = "Azure/avm-res-cognitiveservices-account/azurerm"
  version = "~> 0.6"

  name      = "M37-function-app-openai-b80b"
  kind      = "OpenAI"
  sku_name  = "S0"
  location  = var.primary_location
  parent_id = local.resource_group_id

  tags = var.tags
}

module "aiservices_gandalf" {
  source  = "Azure/avm-res-cognitiveservices-account/azurerm"
  version = "~> 0.6"

  name                     = "m37-gandalf-brucelee-po-resource"
  kind                     = "AIServices"
  sku_name                 = "S0"
  location                 = var.primary_location
  parent_id                = local.resource_group_id
  allow_project_management = true

  tags = var.tags
}

module "aiservices_funcapp" {
  source  = "Azure/avm-res-cognitiveservices-account/azurerm"
  version = "~> 0.6"

  name                     = "m37-function-app-openai-resource"
  kind                     = "AIServices"
  sku_name                 = "S0"
  location                 = var.primary_location
  parent_id                = local.resource_group_id
  allow_project_management = true

  tags = var.tags
}

module "aiservices_forge" {
  source  = "Azure/avm-res-cognitiveservices-account/azurerm"
  version = "~> 0.6"

  name                     = "m37-ai-forge-resource"
  kind                     = "AIServices"
  sku_name                 = "S0"
  location                 = var.primary_location
  parent_id                = local.resource_group_id
  allow_project_management = true

  tags = var.tags
}

# --- Cognitive Services Projects (no AVM - native azurerm) ---
# Note: CognitiveServices projects are child resources managed by the AI Foundry
# platform. They are auto-created via allow_project_management = true on the parent.
# If explicit import is needed, use azapi_resource.
