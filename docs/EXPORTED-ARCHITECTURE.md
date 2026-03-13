# Exported Architecture — Azure for Students Subscription

**Subscription ID:** `aef65f68-df04-4e66-88a0-c7764d32b686`
**Tenant ID:** `287ac9b9-5d68-49ae-9502-97a2d50dd6bc`
**Total Resources:** 78
**Resource Groups:** 11

## Resource Groups Overview

### DefaultResourceGroup-EUS2 (2 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| DefaultWorkspace-aef65f68-df04-4e66-88a0-c7764d32b686-EUS2 | Microsoft.OperationalInsights/workspaces | eastus2 | Available — `Azure/avm-res-operationalinsights-workspace/azurerm` |
| SecurityCenterFree(DefaultWorkspace-aef65f68-df04-4e66-88a0-c7764d32b686-EUS2) | Microsoft.OperationsManagement/solutions | eastus2 | Native — `azurerm_log_analytics_solution` |

### IOTC (1 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| m37 | Microsoft.IoTCentral/IoTApps | eastus2 | Native — `azurerm_iotcentral_application` |

### Mmanthe37-01_2026 (1 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| Mmanthe37ResourceGroup | Microsoft.ManagedIdentity/userAssignedIdentities | eastus2 | Available — `Azure/avm-res-managedidentity-userassignedidentity/azurerm` |

### NetworkWatcherRG (1 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| NetworkWatcher_eastus2 | Microsoft.Network/networkWatchers | eastus2 | Native — `azurerm_network_watcher` |

### azureapp-auto-alerts-bccd64-mmanthe37_live_seminolestate_edu (4 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| azureapp-auto | Microsoft.Insights/actiongroups | global | Native — `azurerm_monitor_action_group` |
| Service Health issue in 'Azure for Students' | Microsoft.Insights/activityLogAlerts | global | Native — `azurerm_monitor_activity_log_alert` |
| mmanthe37 | Microsoft.Kusto/clusters | eastus2 | Available — `Azure/avm-res-kusto-cluster/azurerm` |
| securityagent-m37 | Microsoft.SaaS/resources | global | Skip — `Not Terraform-importable` |

### dashboards (1 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| m37-dashboard-id | Microsoft.ManagedIdentity/userAssignedIdentities | eastus2 | Available — `Azure/avm-res-managedidentity-userassignedidentity/azurerm` |

### m37-student-subscription (54 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| mmanthe37-cache | Microsoft.Cache/Redis | eastus2 | Available — `Azure/avm-res-cache-redis/azurerm` |
| M37-function-app-openai-b80b | Microsoft.CognitiveServices/accounts | eastus2 | Available — `Azure/avm-res-cognitiveservices-account/azurerm` |
| m37-gandalf-brucelee-po-resource | Microsoft.CognitiveServices/accounts | eastus2 | Available — `Azure/avm-res-cognitiveservices-account/azurerm` |
| m37-function-app-openai-resource | Microsoft.CognitiveServices/accounts | eastus2 | Available — `Azure/avm-res-cognitiveservices-account/azurerm` |
| m37-ai-forge-resource | Microsoft.CognitiveServices/accounts | eastus2 | Available — `Azure/avm-res-cognitiveservices-account/azurerm` |
| m37-gandalf-brucelee-po-resource/m37-gandalf-brucelee-powerhour | Microsoft.CognitiveServices/accounts/projects | eastus2 | Skip — `Child resource - managed via parent` |
| m37-function-app-openai-resource/m37-function-app-openai-project | Microsoft.CognitiveServices/accounts/projects | eastus2 | Skip — `Child resource - managed via parent` |
| m37-ai-forge-resource/m37-ai-forge | Microsoft.CognitiveServices/accounts/projects | eastus2 | Skip — `Child resource - managed via parent` |
| m37-function-app-cosmosdbformongodb-aaef | Microsoft.DocumentDb/mongoClusters | eastus2 | Native — `azurerm_cosmosdb_mongo_cluster` |
| mmanthe37-6730771b-b436-4eaf-869c-3fee91d66505 | Microsoft.EventGrid/systemTopics | eastus2 | Native — `azurerm_eventgrid_system_topic` |
| m37studentsubscriptbf7c-b9a0ad14-b693-4d42-a230-fc30511f5ec1 | Microsoft.EventGrid/systemTopics | eastus2 | Native — `azurerm_eventgrid_system_topic` |
| m37-divider | Microsoft.IoTCentral/IoTApps | eastus2 | Native — `azurerm_iotcentral_application` |
| m37-keyvault | Microsoft.KeyVault/vaults | eastus2 | Available — `Azure/avm-res-keyvault-vault/azurerm` |
| id-governance | Microsoft.Logic/workflows | eastus2 | Native — `azurerm_logic_app_workflow` |
| cost | Microsoft.Logic/workflows | eastus2 | Native — `azurerm_logic_app_workflow` |
| m37-external-https | Microsoft.Logic/workflows | eastus2 | Native — `azurerm_logic_app_workflow` |
| mmanthe37-managed-id | Microsoft.ManagedIdentity/userAssignedIdentities | eastus2 | Available — `Azure/avm-res-managedidentity-userassignedidentity/azurerm` |
| mmanthe37DbEndpoint.nic.4d32d12f-872d-4ec0-a3a4-c3a6806a8c1d | Microsoft.Network/networkInterfaces | eastus2 | Native — `azurerm_network_interface` |
| mmanthe37-cache-privateEndpoint.nic.88e7b342-8ca1-4bef-bc9f-e1d38a165c81 | Microsoft.Network/networkInterfaces | eastus2 | Native — `azurerm_network_interface` |
| m37keyvault.nic.7f2e1177-7e44-4515-8bd1-1687c4f07ffd | Microsoft.Network/networkInterfaces | eastus2 | Native — `azurerm_network_interface` |
| privatelink.database.windows.net | Microsoft.Network/privateDnsZones | global | Available — `Azure/avm-res-network-privatednszone/azurerm` |
| privatelink.redis.cache.windows.net | Microsoft.Network/privateDnsZones | global | Available — `Azure/avm-res-network-privatednszone/azurerm` |
| privatelink.vaultcore.azure.net | Microsoft.Network/privateDnsZones | global | Available — `Azure/avm-res-network-privatednszone/azurerm` |
| privatelink.redis.cache.windows.net/privatelink.redis.cache.windows.net-applink | Microsoft.Network/privateDnsZones/virtualNetworkLinks | global | Child — `Child of avm-res-network-privatednszone` |
| privatelink.database.windows.net/privatelink.database.windows.net-dblink | Microsoft.Network/privateDnsZones/virtualNetworkLinks | global | Child — `Child of avm-res-network-privatednszone` |
| privatelink.vaultcore.azure.net/qdzmupyuoohlm | Microsoft.Network/privateDnsZones/virtualNetworkLinks | global | Child — `Child of avm-res-network-privatednszone` |
| mmanthe37DbEndpoint | Microsoft.Network/privateEndpoints | eastus2 | Available — `Azure/avm-res-network-privateendpoint/azurerm` |
| mmanthe37-cache-privateEndpoint | Microsoft.Network/privateEndpoints | eastus2 | Available — `Azure/avm-res-network-privateendpoint/azurerm` |
| m37keyvault | Microsoft.Network/privateEndpoints | eastus2 | Available — `Azure/avm-res-network-privateendpoint/azurerm` |
| m37-virtual-network | Microsoft.Network/virtualNetworks | eastus2 | Available — `Azure/avm-res-network-virtualnetwork/azurerm` |
| mmanthe37Vnet | Microsoft.Network/virtualNetworks | eastus2 | Available — `Azure/avm-res-network-virtualnetwork/azurerm` |
| a3972ab9-8b78-497f-b030-306150233054-dashboard | Microsoft.Portal/dashboards | eastus2 | Native — `azurerm_portal_dashboard` |
| powerblembedded37 | Microsoft.PowerBIDedicated/capacities | eastus2 | Native — `azurerm_powerbi_embedded` |
| m37-purview-resource | Microsoft.Purview/accounts | westus | Native — `azurerm_purview_account` |
| m37-managed-entra | Microsoft.SaaS/resources | global | Skip — `Not Terraform-importable` |
| mmanthe37-server | Microsoft.Sql/servers | eastus2 | Available — `Azure/avm-res-sql-server/azurerm` |
| mmanthe37-server/master | Microsoft.Sql/servers/databases | eastus2 | Child — `Child of avm-res-sql-server` |
| mmanthe37-server/mmanthe37-database | Microsoft.Sql/servers/databases | eastus2 | Child — `Child of avm-res-sql-server` |
| mmanthe37 | Microsoft.Storage/storageAccounts | eastus2 | Available — `Azure/avm-res-storage-storageaccount/azurerm` |
| m37studentsubscriptbf7c | Microsoft.Storage/storageAccounts | eastus2 | Available — `Azure/avm-res-storage-storageaccount/azurerm` |
| arm | Microsoft.Web/connections | eastus2 | Native — `azurerm_api_connection` |
| office365 | Microsoft.Web/connections | eastus2 | Native — `azurerm_api_connection` |
| ASP-m37studentsubscription-b653 | Microsoft.Web/serverFarms | eastus2 | Available — `Azure/avm-res-web-serverfarm/azurerm` |
| ASP-m37studentsubscription-97d9 | Microsoft.Web/serverFarms | eastus2 | Available — `Azure/avm-res-web-serverfarm/azurerm` |
| mmanthe37 | Microsoft.Web/sites | eastus2 | Available — `Azure/avm-res-web-site/azurerm` |
| M37-function-app | Microsoft.Web/sites | eastus2 | Available — `Azure/avm-res-web-site/azurerm` |
| m37 | Microsoft.Web/sites | eastus2 | Available — `Azure/avm-res-web-site/azurerm` |
| Failure Anomalies - M37-function-app | microsoft.alertsmanagement/smartDetectorAlertRules | global | Native — `azurerm_monitor_smart_detector_alert_rule` |
| Failure Anomalies - m37 | microsoft.alertsmanagement/smartDetectorAlertRules | global | Native — `azurerm_monitor_smart_detector_alert_rule` |
| Application Insights Smart Detection | microsoft.insights/actiongroups | global | Native — `azurerm_monitor_action_group` |
| M37-function-app | microsoft.insights/components | eastus2 | Native — `azurerm_application_insights` |
| m37 | microsoft.insights/components | eastus2 | Native — `azurerm_application_insights` |
| M37rule | microsoft.insights/metricalerts | global | Native — `azurerm_monitor_metric_alert` |
| 4db5ed70-eb83-4512-a209-5627f873c029 | microsoft.insights/workbooks | eastus2 | Native — `azurerm_application_insights_workbook` |

### m37azurevisualstudiofunc (6 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| m37azurevisualstudiofunc | Microsoft.Insights/components | eastus2 | Native — `azurerm_application_insights` |
| m37azurevisualstudiofunc-identities-82b550 | Microsoft.ManagedIdentity/userAssignedIdentities | eastus2 | Available — `Azure/avm-res-managedidentity-userassignedidentity/azurerm` |
| m37azurevisualstudiofunc | Microsoft.Storage/storageAccounts | eastus2 | Available — `Azure/avm-res-storage-storageaccount/azurerm` |
| FLEX-m37-azure-visual-studio-function-app-cdf0 | Microsoft.Web/serverFarms | eastus2 | Available — `Azure/avm-res-web-serverfarm/azurerm` |
| m37-azure-visual-studio-function-app | Microsoft.Web/sites | eastus2 | Available — `Azure/avm-res-web-site/azurerm` |
| Failure Anomalies - m37azurevisualstudiofunc | microsoft.alertsmanagement/smartDetectorAlertRules | global | Native — `azurerm_monitor_smart_detector_alert_rule` |

### mmanthe37-server-RG (2 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| mmanthe37-server-DF | Microsoft.DataFactory/factories | eastus2 | Available — `Azure/avm-res-datafactory-factory/azurerm` |
| m37dev | Microsoft.Kusto/clusters | eastus2 | Available — `Azure/avm-res-kusto-cluster/azurerm` |

### rg-mmanthe37-1484 (2 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| ios-vibe-code-app-devel-resource | Microsoft.CognitiveServices/accounts | eastus2 | Available — `Azure/avm-res-cognitiveservices-account/azurerm` |
| ios-vibe-code-app-devel-resource/ios-vibe-code-app-development | Microsoft.CognitiveServices/accounts/projects | eastus2 | Skip — `Child resource - managed via parent` |

### rg-mmanthe37-6339 (4 resources)

| Resource Name | Type | Location | AVM Status |
|---|---|---|---|
| mmanthe37-6339-resource | Microsoft.CognitiveServices/accounts | eastus2 | Available — `Azure/avm-res-cognitiveservices-account/azurerm` |
| m37-development-resource | Microsoft.CognitiveServices/accounts | eastus2 | Available — `Azure/avm-res-cognitiveservices-account/azurerm` |
| mmanthe37-6339-resource/mmanthe37-6339 | Microsoft.CognitiveServices/accounts/projects | eastus2 | Skip — `Child resource - managed via parent` |
| m37-development-resource/m37-development | Microsoft.CognitiveServices/accounts/projects | eastus2 | Skip — `Child resource - managed via parent` |

## Dependency Map

### Core Infrastructure
- **Virtual Networks** (2) → Subnets → Private Endpoints → Private DNS Zones
- **Storage Accounts** (3) → Used by Function Apps, Data Factory, diagnostics
- **Key Vault** (1) → Secrets referenced by web apps, logic apps

### Compute & Application Layer
- **App Service Plans** (3) → Host Web Apps / Function Apps (4 total)
- **Logic Apps** (3) → Connected via API Connections (2) to ARM
- **Cognitive Services / AI** (7 accounts + 6 projects) → OpenAI, AI services

### Data Layer
- **SQL Server** (1) → Databases (2)
- **Redis Cache** (1) → Session/cache store
- **Kusto (ADX) Clusters** (2) → Analytics
- **Data Factory** (1) → ETL pipelines
- **MongoDB (vCore)** (1) → Document store
- **Purview** (1) → Data governance

### Monitoring & Governance
- **Log Analytics Workspace** (1) → Collects diagnostics from all resources
- **Application Insights** (3) → Monitors web apps and function apps
- **Smart Detector Alert Rules** (3) → Anomaly detection
- **Action Groups** (2) → Alert notification routing
- **Metric Alerts** (1) → Performance thresholds

### Identity
- **User-Assigned Managed Identities** (4) → Used by Cognitive Services, Web Apps

### IoT & Events
- **IoT Central Apps** (2) → Device management
- **Event Grid System Topics** (2) → Event routing

### Other
- **Power BI Dedicated Capacity** (1)
- **SaaS Resources** (2) — Not Terraform-importable
- **Portal Dashboard** (1)

## AVM Module Coverage

| Category | Count | Coverage |
|---|---|---|
| AVM modules available | 14 types | Primary resources use AVM |
| Native azurerm fallback | 19 types | Monitoring, alerts, Logic Apps, IoT |
| Child resources | 2 types | Managed by parent AVM modules |
| Skipped | 2 types | SaaS resources, CognitiveServices projects |
