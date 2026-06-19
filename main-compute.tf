# =============================================================================
# COMPUTE / WEB - App Service Plans, Web Apps, Function Apps, IoT Central
# =============================================================================

# --- App Service Plans ---

module "asp_basic" {
  source  = "Azure/avm-res-web-serverfarm/azurerm"
  version = "~> 0.5"

  name                = "ASP-m37studentsubscription-b653"
  location            = var.primary_location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = "B1"

  zone_balancing_enabled = false
  worker_count           = 1

  tags = var.tags
}

module "asp_flex_consumption" {
  source  = "Azure/avm-res-web-serverfarm/azurerm"
  version = "~> 0.5"

  name                = "ASP-m37studentsubscription-97d9"
  location            = var.primary_location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = "FC1"

  zone_balancing_enabled = false
  worker_count           = 1

  tags = var.tags
}

module "asp_premium" {
  source  = "Azure/avm-res-web-serverfarm/azurerm"
  version = "~> 0.5"

  name                = "m37azd-app-serviceplan"
  location            = var.tertiary_location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = "P0v3"

  zone_balancing_enabled = false
  worker_count           = 1

  tags = var.tags
}

# --- Web Apps ---

module "webapp_m37" {
  source  = "Azure/avm-res-web-site/azurerm"
  version = "~> 0.15"

  name                     = "m37"
  location                 = var.primary_location
  parent_id                = local.resource_group_id
  service_plan_resource_id = module.asp_basic.resource_id
  kind                     = "webapp"
  dapr_config              = {} # Workaround for module validation bug with null default

  tags = var.tags
}

module "webapp_mmanthe37" {
  source  = "Azure/avm-res-web-site/azurerm"
  version = "~> 0.15"

  name                     = "mmanthe37"
  location                 = var.primary_location
  parent_id                = local.resource_group_id
  service_plan_resource_id = module.asp_basic.resource_id
  kind                     = "webapp"
  dapr_config              = {} # Workaround for module validation bug with null default

  tags = var.tags
}

# --- Function App ---

module "funcapp_m37" {
  source  = "Azure/avm-res-web-site/azurerm"
  version = "~> 0.15"

  name                     = "M37-function-app"
  location                 = var.primary_location
  parent_id                = local.resource_group_id
  service_plan_resource_id = module.asp_flex_consumption.resource_id
  kind                     = "functionapp"
  dapr_config              = {} # Workaround for module validation bug with null default

  application_insights_connection_string = module.appinsights_funcapp.connection_string
  application_insights_key               = module.appinsights_funcapp.instrumentation_key

  tags = var.tags
}

# --- IoT Central (no AVM module - native resource) ---

resource "azurerm_iotcentral_application" "m37_divider" {
  name                = "m37-divider"
  resource_group_name = var.resource_group_name
  location            = var.primary_location
  sub_domain          = "m37-divider"
  display_name        = "m37-divider"

  sku = "ST1"

  tags = var.tags
}
