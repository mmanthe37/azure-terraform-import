###############################################################################
# outputs.tf — Key Resource IDs and Endpoints
###############################################################################

# =============================================================================
# Resource Groups
# =============================================================================

output "resource_group_ids" {
  description = "Map of resource group names to their IDs"
  value = {
    main    = azurerm_resource_group.main.id
    func    = azurerm_resource_group.func.id
    ai_6339 = azurerm_resource_group.ai_6339.id
    ai_1484 = azurerm_resource_group.ai_1484.id
    alerts  = azurerm_resource_group.alerts.id
    default = azurerm_resource_group.default_eus2.id
  }
}

# =============================================================================
# Networking
# =============================================================================

output "vnet_ids" {
  description = "Virtual Network resource IDs"
  value = {
    m37_virtual_network = module.vnet_m37.resource_id
    mmanthe37_vnet      = module.vnet_mmanthe37.resource_id
  }
}

# =============================================================================
# Storage
# =============================================================================

output "storage_account_ids" {
  description = "Storage account resource IDs"
  value = {
    m37studentsubscriptbf7c = module.storage_m37.resource_id
    mmanthe37               = module.storage_mmanthe37.resource_id
  }
}

output "storage_primary_endpoints" {
  description = "Storage account primary blob endpoints"
  sensitive   = true
  value = {
    m37studentsubscriptbf7c = module.storage_m37.resource
    mmanthe37               = module.storage_mmanthe37.resource
  }
}

# =============================================================================
# Key Vault
# =============================================================================

output "key_vault_id" {
  description = "Key Vault resource ID"
  value       = module.keyvault_m37.resource_id
}

output "key_vault_uri" {
  description = "Key Vault URI"
  value       = module.keyvault_m37.resource_id
}

# =============================================================================
# SQL
# =============================================================================

output "sql_server_id" {
  description = "SQL Server resource ID"
  value       = module.sql_server_mmanthe37.resource_id
}

output "sql_server_fqdn" {
  description = "SQL Server FQDN"
  value       = module.sql_server_mmanthe37.resource.fully_qualified_domain_name
}

# =============================================================================
# App Service / Web Apps
# =============================================================================

output "webapp_default_hostnames" {
  description = "Web App default hostnames"
  value = {
    m37       = azurerm_linux_web_app.m37.default_hostname
    mmanthe37 = azurerm_linux_web_app.mmanthe37.default_hostname
  }
}

output "function_app_default_hostname" {
  description = "Function App default hostname"
  value       = azurerm_linux_function_app.m37.default_hostname
}

# =============================================================================
# Redis Cache
# =============================================================================

output "redis_id" {
  description = "Redis Cache resource ID"
  value       = module.redis_m37.resource_id
}

output "redis_hostname" {
  description = "Redis Cache hostname"
  value       = module.redis_m37.resource.hostname
}

# =============================================================================
# Monitoring
# =============================================================================

output "log_analytics_workspace_id" {
  description = "Log Analytics Workspace resource ID"
  value       = module.law_m37.resource_id
}

output "log_analytics_workspace_customer_id" {
  description = "Log Analytics Workspace customer (workspace) ID"
  value       = module.law_m37.resource.workspace_id
}

# =============================================================================
# Kusto / Data Explorer
# =============================================================================

# NOTE: Kusto modules are commented out due to AVM module language_extensions bug.
# Uncomment when the module is fixed.
# output "kusto_cluster_ids" {
#   description = "Kusto cluster resource IDs"
#   value = {
#     cluster_1 = module.kusto_m37dev.resource_id
#     cluster_2 = module.kusto_mmanthe37.resource_id
#   }
# }

# =============================================================================
# Data Factory
# =============================================================================

output "data_factory_id" {
  description = "Data Factory resource ID"
  value       = module.adf_m37.resource_id
}

# =============================================================================
# Notes
# =============================================================================
# TODO: After terraform init and state import, verify all output references
# against actual module output names. AVM module outputs may vary by version.
# Common AVM outputs: resource_id, resource, name
