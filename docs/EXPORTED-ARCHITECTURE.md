# Exported Architecture Overview

## Subscription: Azure for Students
- **Subscription ID**: `aef65f68-df04-4e66-88a0-c7764d32b686`
- **Tenant ID**: `287ac9b9-5d68-49ae-9502-97a2d50dd6bc`
- **Resource Group**: `m37-student-subscription`
- **Primary Regions**: East US 2, East US, West US 3

## Architecture Diagram (Logical)

```
┌─────────────────────────────────────────────────────────────────────┐
│                    m37-student-subscription (RG)                    │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌─── NETWORKING ──────────────────────────────────────────────┐    │
│  │                                                              │    │
│  │  m37-virtual-network (10.0.0.0/16)                          │    │
│  │    └── default (10.0.0.0/24)                                │    │
│  │                                                              │    │
│  │  mmanthe37Vnet (10.0.0.0/16)                                │    │
│  │    ├── subnet0124 (10.0.2.0/24)                             │    │
│  │    ├── mmanthe37Subnet (10.0.0.0/24) ◄── Private Endpoints  │    │
│  │    └── mmanthe37AppSubnet (10.0.1.0/24)                     │    │
│  │                                                              │    │
│  │  Private Endpoints (all on mmanthe37Subnet):                │    │
│  │    ├── mmanthe37DbEndpoint ──► mmanthe37-server (SQL)       │    │
│  │    ├── mmanthe37-cache-privateEndpoint ──► mmanthe37-cache  │    │
│  │    └── m37keyvault ──► m37-keyvault (Key Vault)             │    │
│  │                                                              │    │
│  │  Private DNS Zones:                                         │    │
│  │    ├── privatelink.database.windows.net                     │    │
│  │    ├── privatelink.redis.cache.windows.net                  │    │
│  │    ├── privatelink.redis.azure.net                          │    │
│  │    └── privatelink.vaultcore.azure.net                      │    │
│  └──────────────────────────────────────────────────────────────┘    │
│                                                                     │
│  ┌─── COMPUTE / WEB ──────────────────────────────────────────┐    │
│  │                                                              │    │
│  │  ASP-m37studentsubscription-b653 (B1/Basic, Linux)          │    │
│  │    ├── m37 (Web App, Linux)                                 │    │
│  │    └── mmanthe37 (Web App, Linux)                           │    │
│  │                                                              │    │
│  │  ASP-m37studentsubscription-97d9 (FC1/FlexConsumption)      │    │
│  │    └── M37-function-app (Function App)                      │    │
│  │                                                              │    │
│  │  m37azd-app-serviceplan (P0v3/Premium, Linux) [West US 3]   │    │
│  │                                                              │    │
│  │  m37-divider (IoT Central App) [East US 2]                  │    │
│  └──────────────────────────────────────────────────────────────┘    │
│                                                                     │
│  ┌─── DATA ───────────────────────────────────────────────────┐    │
│  │                                                              │    │
│  │  mmanthe37-server (SQL Server v12.0)                        │    │
│  │    └── mmanthe37-database (GP_S_Gen5/GeneralPurpose, 32GB)  │    │
│  │    (Private Endpoint: mmanthe37DbEndpoint)                  │    │
│  │                                                              │    │
│  │  mmanthe37-cache (Redis, Basic C0, v6.0)                   │    │
│  │    (Private Endpoint: mmanthe37-cache-privateEndpoint)       │    │
│  │                                                              │    │
│  │  m37-function-app-cosmosdbformongodb-aaef (Cosmos DB Mongo) │    │
│  │                                                              │    │
│  │  Storage Accounts:                                          │    │
│  │    ├── mmanthe37 (Standard_RAGRS, StorageV2)                │    │
│  │    ├── m37studentsubscriptbf7c (Standard_LRS, StorageV2)    │    │
│  │    └── mmanthe37tfstate (Standard_LRS, StorageV2) [East US] │    │
│  └──────────────────────────────────────────────────────────────┘    │
│                                                                     │
│  ┌─── AI / COGNITIVE SERVICES ────────────────────────────────┐    │
│  │                                                              │    │
│  │  M37-function-app-openai-b80b (OpenAI, S0)                 │    │
│  │  m37-gandalf-brucelee-po-resource (AIServices, S0)          │    │
│  │    └── project: m37-gandalf-brucelee-powerhour              │    │
│  │  m37-function-app-openai-resource (AIServices, S0)          │    │
│  │    └── project: m37-function-app-openai-project             │    │
│  │  m37-ai-forge-resource (AIServices, S0)                     │    │
│  │    └── project: m37-ai-forge                                │    │
│  └──────────────────────────────────────────────────────────────┘    │
│                                                                     │
│  ┌─── SECURITY ───────────────────────────────────────────────┐    │
│  │                                                              │    │
│  │  Key Vaults:                                                │    │
│  │    ├── m37-keyvault (Standard) [East US 2]                  │    │
│  │    │   (Private Endpoint: m37keyvault)                      │    │
│  │    └── m37keyvault (Standard) [East US]                     │    │
│  │                                                              │    │
│  │  Managed Identities:                                        │    │
│  │    ├── mmanthe37-managed-id [East US 2]                     │    │
│  │    ├── m37-runtime-mi [East US]                             │    │
│  │    └── m37-cicd-mi [East US]                                │    │
│  └──────────────────────────────────────────────────────────────┘    │
│                                                                     │
│  ┌─── INTEGRATION ────────────────────────────────────────────┐    │
│  │                                                              │    │
│  │  Logic Apps:                                                │    │
│  │    ├── id-governance                                        │    │
│  │    ├── cost                                                 │    │
│  │    └── m37-external-https                                   │    │
│  │                                                              │    │
│  │  API Connections: arm, office365                            │    │
│  └──────────────────────────────────────────────────────────────┘    │
│                                                                     │
│  ┌─── MONITORING ─────────────────────────────────────────────┐    │
│  │                                                              │    │
│  │  Application Insights: M37-function-app, m37               │    │
│  │  Alerts: Failure Anomalies (x2), M37rule                   │    │
│  │  Action Group: Application Insights Smart Detection         │    │
│  └──────────────────────────────────────────────────────────────┘    │
│                                                                     │
│  ┌─── OTHER ──────────────────────────────────────────────────┐    │
│  │                                                              │    │
│  │  m37acrreg (Container Registry, Standard) [East US]         │    │
│  │  powerblembedded37 (Power BI Dedicated) [East US 2]         │    │
│  │  m37-purview-resource (Purview) [West US]                   │    │
│  │  m37-managed-entra (SaaS) [Global]                          │    │
│  └──────────────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────────────┘
```

## Dependency Map

### Network Dependencies
```
mmanthe37Vnet
  └── mmanthe37Subnet
       ├── mmanthe37DbEndpoint ──► mmanthe37-server
       │     └── privatelink.database.windows.net (DNS Zone + VNet Link)
       ├── mmanthe37-cache-privateEndpoint ──► mmanthe37-cache
       │     ├── privatelink.redis.cache.windows.net (DNS Zone + VNet Link)
       │     └── privatelink.redis.azure.net (DNS Zone + VNet Link)
       └── m37keyvault ──► m37-keyvault
             └── privatelink.vaultcore.azure.net (DNS Zone + VNet Link)
```

### Web App Dependencies
```
ASP-m37studentsubscription-b653 → m37, mmanthe37 (Web Apps)
ASP-m37studentsubscription-97d9 → M37-function-app
  → M37-function-app (App Insights)
  → M37-function-app-openai-b80b (OpenAI)
  → m37studentsubscriptbf7c (Storage)
  → m37-function-app-cosmosdbformongodb-aaef (Cosmos DB)
```

## AVM Module Mapping

| Azure Resource Type | AVM Module | Status |
|---|---|---|
| Microsoft.Network/virtualNetworks | avm-res-network-virtualnetwork | Available |
| Microsoft.Network/privateDnsZones | avm-res-network-privatednszone | Available |
| Microsoft.Network/privateEndpoints | avm-res-network-privateendpoint | Available |
| Microsoft.Storage/storageAccounts | avm-res-storage-storageaccount | Available |
| Microsoft.Sql/servers | avm-res-sql-server | Available |
| Microsoft.Cache/Redis | avm-res-cache-redis | Available |
| Microsoft.KeyVault/vaults | avm-res-keyvault-vault | Available |
| Microsoft.ContainerRegistry/registries | avm-res-containerregistry-registry | Available |
| Microsoft.CognitiveServices/accounts | avm-res-cognitiveservices-account | Available |
| Microsoft.ManagedIdentity/userAssignedIdentities | avm-res-managedidentity-userassignedidentity | Available |
| Microsoft.Logic/workflows | avm-res-logic-workflow | Available |
| Microsoft.Insights/components | avm-res-insights-component | Available |
| Microsoft.DocumentDb/mongoClusters | avm-res-documentdb-mongocluster | Available |
| Microsoft.Web/serverFarms | avm-res-web-serverfarm | Available |
| Microsoft.Web/sites | avm-res-web-site | Available |
| Microsoft.Web/connections | avm-res-web-connection | Available |

### Non-AVM Resources (native azurerm fallback)

| Resource Type | Reason |
|---|---|
| Microsoft.IoTCentral/IoTApps | No AVM module available |
| Microsoft.EventGrid/systemTopics | AVM module in Proposed status |
| Microsoft.PowerBIDedicated/capacities | AVM module in Proposed status |
| Microsoft.Purview/accounts | AVM module in Proposed status |
| Microsoft.SaaS/resources | No AVM module available |
| microsoft.alertsmanagement/smartDetectorAlertRules | No AVM module available |
| microsoft.insights/actiongroups | AVM module in Proposed status |
| microsoft.insights/metricalerts | AVM module in Proposed status |
| microsoft.insights/workbooks | No AVM module available |
| Microsoft.Portal/dashboards | Available (avm-res-portal-dashboard) |
