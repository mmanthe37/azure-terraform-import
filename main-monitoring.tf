# =============================================================================
# MONITORING - Application Insights, Alerts, Action Groups
# =============================================================================

# Application Insights requires a Log Analytics workspace.
# If one doesn't exist, we reference an existing one or create one.

resource "azurerm_log_analytics_workspace" "main" {
  name                = "m37-log-analytics"
  location            = var.primary_location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30

  tags = var.tags
}

# --- Application Insights ---

module "appinsights_funcapp" {
  source  = "Azure/avm-res-insights-component/azurerm"
  version = "~> 0.2"

  name                = "M37-function-app"
  location            = var.primary_location
  resource_group_name = var.resource_group_name
  workspace_id        = azurerm_log_analytics_workspace.main.id
  application_type    = "web"

  tags = var.tags
}

module "appinsights_m37" {
  source  = "Azure/avm-res-insights-component/azurerm"
  version = "~> 0.2"

  name                = "m37"
  location            = var.primary_location
  resource_group_name = var.resource_group_name
  workspace_id        = azurerm_log_analytics_workspace.main.id
  application_type    = "web"

  tags = var.tags
}

# --- Action Group (no AVM - native azurerm) ---

resource "azurerm_monitor_action_group" "smart_detection" {
  name                = "Application Insights Smart Detection"
  resource_group_name = var.resource_group_name
  short_name          = "SmartDetect"

  tags = var.tags
}

# --- Smart Detector Alert Rules (no AVM - native azurerm) ---

resource "azurerm_monitor_smart_detector_alert_rule" "funcapp_failure" {
  name                = "Failure Anomalies - M37-function-app"
  resource_group_name = var.resource_group_name
  severity            = "Sev3"
  scope_resource_ids  = [module.appinsights_funcapp.resource_id]
  frequency           = "PT1M"
  detector_type       = "FailureAnomaliesDetector"

  action_group {
    ids = [azurerm_monitor_action_group.smart_detection.id]
  }

  tags = var.tags
}

resource "azurerm_monitor_smart_detector_alert_rule" "m37_failure" {
  name                = "Failure Anomalies - m37"
  resource_group_name = var.resource_group_name
  severity            = "Sev3"
  scope_resource_ids  = [module.appinsights_m37.resource_id]
  frequency           = "PT1M"
  detector_type       = "FailureAnomaliesDetector"

  action_group {
    ids = [azurerm_monitor_action_group.smart_detection.id]
  }

  tags = var.tags
}

# --- Metric Alert (no AVM - native azurerm) ---

resource "azurerm_monitor_metric_alert" "m37rule" {
  name                = "M37rule"
  resource_group_name = var.resource_group_name
  scopes              = [module.appinsights_m37.resource_id]
  severity            = 3
  frequency           = "PT1M"
  window_size         = "PT5M"
  enabled             = true

  criteria {
    metric_namespace = "Microsoft.KeyVault/vaults"
    metric_name      = "Availability"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 1.0
  }

  tags = var.tags
}

# --- Workbook (no AVM - native azurerm) ---

resource "azurerm_application_insights_workbook" "main" {
  name                = "4db5ed70-eb83-4512-a209-5627f873c029"
  resource_group_name = var.resource_group_name
  location            = var.primary_location
  display_name        = "m37-workbook"
  data_json           = jsonencode({})

  tags = var.tags
}
