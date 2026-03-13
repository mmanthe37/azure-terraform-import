# Azure Infrastructure as Code — Terraform Import

Terraform configuration managing **78 Azure resources** across **11 resource groups** in the Azure for Students subscription, imported from live infrastructure using Azure Verified Modules (AVM).

## Resource Inventory

| Category | Count | Module Type |
|---|---|---|
| Resource Groups | 11 | `azurerm_resource_group` |
| Virtual Networks + Subnets | 2 VNets, 4 subnets | AVM `avm-res-network-virtualnetwork` |
| Storage Accounts | 2 | AVM `avm-res-storage-storageaccount` |
| Key Vault | 1 | AVM `avm-res-keyvault-vault` |
| SQL Server + Databases | 1 server, 2 DBs | AVM `avm-res-sql-server` |
| Redis Cache | 1 | AVM `avm-res-cache-redis` |
| Cognitive Services | 7 (1 OpenAI + 6 AIServices) | AVM (OpenAI) / `azurerm_cognitive_account` (AIServices) |
| App Service Plans | 3 (1 B1 + 2 FC1) | AVM `avm-res-web-serverfarm` |
| Web Apps | 2 | `azurerm_linux_web_app` |
| Function Apps | 2 | `azurerm_linux_function_app` |
| Private Endpoints | 3 | AVM `avm-res-network-privateendpoint` |
| Private DNS Zones | 3 | AVM `avm-res-network-privatednszone` |
| Logic Apps | 1 | `azurerm_logic_app_workflow` |
| IoT Central | 2 | `azurerm_iotcentral_application` |
| Event Grid Topics | 2 | `azurerm_eventgrid_system_topic` |
| Log Analytics | 1 | AVM `avm-res-operationalinsights-workspace` |
| App Insights | 1 | AVM `avm-res-insights-component` |
| Power BI Embedded | 1 | `azurerm_powerbi_embedded` |
| Purview | 1 | `azurerm_purview_account` |
| Other | Managed identities, API connections, Network Watcher | Native `azurerm_*` |

## Prerequisites

- **Terraform** >= 1.11.4 (required for AVM SQL ephemeral variables)
- **Azure CLI** authenticated (`az login`)
- **Subscription access**: Owner role on `aef65f68-df04-4e66-88a0-c7764d32b686`

## Quick Start

```bash
# 1. Copy and fill in variables
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with real values

# 2. Or set sensitive values via environment
export TF_VAR_sql_admin_password="your-password-here"

# 3. Initialize and plan
terraform init
terraform plan

# 4. Apply (imports existing resources + creates telemetry sub-resources)
terraform apply
```

## Known Limitations

| Issue | Workaround | Tracking |
|---|---|---|
| AVM Kusto module `language_extensions` bug | Kusto clusters commented out | AVM v0.1.0 |
| AVM Web Site module `dapr_config` null validation | Using native `azurerm_linux_web_app/function_app` | AVM v0.15.x |
| AzAPI provider "Missing Resource Identity" for AIServices | Using native `azurerm_cognitive_account` for 6 AIServices | AzAPI 2.8.0 |
| Cosmos MongoDB vCore | No `azurerm_cosmosdb_mongo_cluster` resource type | Commented out |
| AutomationTask Logic Apps | `azurerm_logic_app_workflow` lacks `kind` attribute | 2 apps unmanaged |
| FC1 ASP `worker_count` drift | AVM minimum is 1, Azure reports 0 for Flex Consumption | Cosmetic, 2 changes per apply |

## File Structure

```
├── main.tf                  # All modules, resources, and import blocks (~1600 lines)
├── providers.tf             # azurerm provider config
├── variables.tf             # Input variable declarations
├── outputs.tf               # Key resource IDs and endpoints
├── terraform.tfvars.example # Template with placeholder values
├── .gitignore               # Excludes state, .terraform/, secrets
├── docs/
│   ├── EXPORTED-ARCHITECTURE.md   # Architecture overview
│   └── exported-resources.json    # Full resource inventory with ARM IDs
└── plans/                   # Development plans
```
