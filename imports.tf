# =============================================================================
# IMPORT BLOCKS - Maps live Azure resources to Terraform state
# =============================================================================
# Generated from subscription: aef65f68-df04-4e66-88a0-c7764d32b686
# Resource Group: m37-student-subscription
# =============================================================================

# --- Virtual Networks ---

import {
  to = module.vnet_m37.azapi_resource.vnet
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/virtualNetworks/m37-virtual-network"
}

import {
  to = module.vnet_m37.module.subnet["default"].azapi_resource.subnet[0]
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/virtualNetworks/m37-virtual-network/subnets/default"
}

import {
  to = module.vnet_mmanthe37.azapi_resource.vnet
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/virtualNetworks/mmanthe37Vnet"
}

import {
  to = module.vnet_mmanthe37.module.subnet["subnet0124"].azapi_resource.subnet[0]
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/virtualNetworks/mmanthe37Vnet/subnets/subnet0124"
}

import {
  to = module.vnet_mmanthe37.module.subnet["mmanthe37Subnet"].azapi_resource.subnet[0]
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/virtualNetworks/mmanthe37Vnet/subnets/mmanthe37Subnet"
}

import {
  to = module.vnet_mmanthe37.module.subnet["mmanthe37AppSubnet"].azapi_resource.subnet[0]
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/virtualNetworks/mmanthe37Vnet/subnets/mmanthe37AppSubnet"
}

# --- Private DNS Zones ---

import {
  to = module.dns_zone_sql.azapi_resource.private_dns_zone
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateDnsZones/privatelink.database.windows.net"
}

import {
  to = module.dns_zone_sql.module.virtual_network_links["dblink"].azapi_resource.private_dns_zone_network_link
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateDnsZones/privatelink.database.windows.net/virtualNetworkLinks/privatelink.database.windows.net-dblink"
}

import {
  to = module.dns_zone_redis_cache.azapi_resource.private_dns_zone
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateDnsZones/privatelink.redis.cache.windows.net"
}

import {
  to = module.dns_zone_redis_cache.module.virtual_network_links["applink"].azapi_resource.private_dns_zone_network_link
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateDnsZones/privatelink.redis.cache.windows.net/virtualNetworkLinks/privatelink.redis.cache.windows.net-applink"
}

import {
  to = module.dns_zone_redis_azure.azapi_resource.private_dns_zone
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateDnsZones/privatelink.redis.azure.net"
}

import {
  to = module.dns_zone_redis_azure.module.virtual_network_links["link"].azapi_resource.private_dns_zone_network_link
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateDnsZones/privatelink.redis.azure.net/virtualNetworkLinks/hqzgttv2ujnzs"
}

import {
  to = module.dns_zone_keyvault.azapi_resource.private_dns_zone
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateDnsZones/privatelink.vaultcore.azure.net"
}

import {
  to = module.dns_zone_keyvault.module.virtual_network_links["link"].azapi_resource.private_dns_zone_network_link
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateDnsZones/privatelink.vaultcore.azure.net/virtualNetworkLinks/qdzmupyuoohlm"
}

# --- Private Endpoints ---

import {
  to = module.pe_sql.azurerm_private_endpoint.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateEndpoints/mmanthe37DbEndpoint"
}

import {
  to = module.pe_redis.azurerm_private_endpoint.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateEndpoints/mmanthe37-cache-privateEndpoint"
}

import {
  to = module.pe_keyvault.azurerm_private_endpoint.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Network/privateEndpoints/m37keyvault"
}

# --- SQL Server + Database ---

import {
  to = module.sql_server.azurerm_mssql_server.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Sql/servers/mmanthe37-server"
}

import {
  to = module.sql_server.module.database["mmanthe37-database"].azurerm_mssql_database.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Sql/servers/mmanthe37-server/databases/mmanthe37-database"
}

# --- Redis Cache ---

import {
  to = module.redis.azurerm_redis_cache.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Cache/redis/mmanthe37-cache"
}

# --- Cosmos DB for MongoDB (vCore) ---

import {
  to = module.cosmos_mongo.azapi_resource.mongo_cluster
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.DocumentDB/mongoClusters/m37-function-app-cosmosdbformongodb-aaef"
}

# --- Storage Accounts ---

import {
  to = module.storage_mmanthe37.azurerm_storage_account.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Storage/storageAccounts/mmanthe37"
}

import {
  to = module.storage_funcapp.azurerm_storage_account.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Storage/storageAccounts/m37studentsubscriptbf7c"
}

import {
  to = module.storage_tfstate.azurerm_storage_account.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Storage/storageAccounts/mmanthe37tfstate"
}

# --- App Service Plans ---

import {
  to = module.asp_basic.azurerm_service_plan.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Web/serverFarms/ASP-m37studentsubscription-b653"
}

import {
  to = module.asp_flex_consumption.azurerm_service_plan.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Web/serverFarms/ASP-m37studentsubscription-97d9"
}

import {
  to = module.asp_premium.azurerm_service_plan.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Web/serverFarms/m37azd-app-serviceplan"
}

# --- Web Apps ---

import {
  to = module.webapp_m37.azapi_resource.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Web/sites/m37"
}

import {
  to = module.webapp_mmanthe37.azapi_resource.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Web/sites/mmanthe37"
}

# --- Function App ---

import {
  to = module.funcapp_m37.azapi_resource.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Web/sites/M37-function-app"
}

# --- IoT Central ---

import {
  to = azurerm_iotcentral_application.m37_divider
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.IoTCentral/iotApps/m37-divider"
}

# --- Key Vaults ---

import {
  to = module.keyvault_eastus2.azurerm_key_vault.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.KeyVault/vaults/m37-keyvault"
}

import {
  to = module.keyvault_eastus.azurerm_key_vault.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.KeyVault/vaults/m37keyvault"
}

# --- Managed Identities ---

import {
  to = module.identity_mmanthe37.azurerm_user_assigned_identity.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.ManagedIdentity/userAssignedIdentities/mmanthe37-managed-id"
}

import {
  to = module.identity_runtime.azurerm_user_assigned_identity.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.ManagedIdentity/userAssignedIdentities/m37-runtime-mi"
}

import {
  to = module.identity_cicd.azurerm_user_assigned_identity.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.ManagedIdentity/userAssignedIdentities/m37-cicd-mi"
}

# --- Cognitive Services ---

import {
  to = module.openai_funcapp.azapi_resource.this[0]
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.CognitiveServices/accounts/M37-function-app-openai-b80b"
}

import {
  to = module.aiservices_gandalf.azapi_resource.ai_service[0]
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.CognitiveServices/accounts/m37-gandalf-brucelee-po-resource"
}

import {
  to = module.aiservices_funcapp.azapi_resource.ai_service[0]
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.CognitiveServices/accounts/m37-function-app-openai-resource"
}

import {
  to = module.aiservices_forge.azapi_resource.ai_service[0]
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.CognitiveServices/accounts/m37-ai-forge-resource"
}

# --- Logic Apps ---

import {
  to = module.logic_id_governance.azapi_resource.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Logic/workflows/id-governance"
}

import {
  to = module.logic_cost.azapi_resource.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Logic/workflows/cost"
}

import {
  to = module.logic_external_https.azapi_resource.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Logic/workflows/m37-external-https"
}

# --- API Connections ---

import {
  to = module.connection_arm.azurerm_api_connection.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Web/connections/arm"
}

import {
  to = module.connection_office365.azurerm_api_connection.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Web/connections/office365"
}

# --- Application Insights ---

import {
  to = module.appinsights_funcapp.azurerm_application_insights.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Insights/components/M37-function-app"
}

import {
  to = module.appinsights_m37.azurerm_application_insights.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Insights/components/m37"
}

# --- Container Registry ---

import {
  to = module.acr.azurerm_container_registry.this
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.ContainerRegistry/registries/m37acrreg"
}

# --- Event Grid System Topics ---

import {
  to = azurerm_eventgrid_system_topic.storage_mmanthe37
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.EventGrid/systemTopics/mmanthe37-6730771b-b436-4eaf-869c-3fee91d66505"
}

import {
  to = azurerm_eventgrid_system_topic.storage_funcapp
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.EventGrid/systemTopics/m37studentsubscriptbf7c-b9a0ad14-b693-4d42-a230-fc30511f5ec1"
}

import {
  to = azurerm_eventgrid_system_topic.storage_tfstate
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.EventGrid/systemTopics/mmanthe37tfstate-61e5b420-ff48-4082-9634-cb21afeb76d9"
}

# --- Monitoring ---

import {
  to = azurerm_monitor_action_group.smart_detection
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Insights/actionGroups/Application Insights Smart Detection"
}

import {
  to = azurerm_monitor_smart_detector_alert_rule.funcapp_failure
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.AlertsManagement/smartDetectorAlertRules/Failure Anomalies - M37-function-app"
}

import {
  to = azurerm_monitor_smart_detector_alert_rule.m37_failure
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.AlertsManagement/smartDetectorAlertRules/Failure Anomalies - m37"
}

import {
  to = azurerm_monitor_metric_alert.m37rule
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Insights/metricAlerts/M37rule"
}

import {
  to = azurerm_application_insights_workbook.main
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Insights/workbooks/4db5ed70-eb83-4512-a209-5627f873c029"
}

# --- Other ---

import {
  to = azurerm_powerbi_embedded.main
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.PowerBIDedicated/capacities/powerblembedded37"
}

import {
  to = azurerm_purview_account.main
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Purview/accounts/m37-purview-resource"
}

import {
  to = azurerm_portal_dashboard.main
  id = "/subscriptions/aef65f68-df04-4e66-88a0-c7764d32b686/resourceGroups/m37-student-subscription/providers/Microsoft.Portal/dashboards/a3972ab9-8b78-497f-b030-306150233054-dashboard"
}
