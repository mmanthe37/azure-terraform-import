###############################################################################
# main.tf — Azure Infrastructure Import Scaffolding
#
# Subscription : aef65f68-df04-4e66-88a0-c7764d32b686 (Azure for Students)
# Tenant       : 287ac9b9-5d68-49ae-9502-97a2d50dd6bc
# Primary Region: eastus2
# Total Resources: ~78 across 11 resource groups
#
# IMPORT WORKFLOW:
#   1. Copy terraform.tfvars.example -> terraform.tfvars and fill values
#   2. terraform init
#   3. terraform plan  (verify import addresses — adjust if needed)
#   4. terraform apply (imports state, zero changes expected)
#   5. Refine resource properties with actual values from state
#
# NOTE: AVM module internal resource addresses (e.g. module.x.azurerm_y.this[0])
# are best-effort placeholders. After `terraform init`, run:
#   terraform state list
# or check each AVM module README to confirm the correct addresses.
# IMPORTANT: The AVM VNet module uses AzAPI (not azurerm) internally.
# VNet/subnet import addresses will need verification after init.
###############################################################################

# =============================================================================
# Locals
# =============================================================================

locals {
  location = var.location
  tags     = var.tags

  # Resource group names (all 11)
  rg_main       = "m37-student-subscription"
  rg_func       = "m37azurevisualstudiofunc"
  rg_ai_6339    = "rg-mmanthe37-6339"
  rg_ai_1484    = "rg-mmanthe37-1484"
  rg_alerts     = "azureapp-auto-alerts-bccd64-mmanthe37_live_seminolestate_edu"
  rg_default    = "DefaultResourceGroup-EUS2"
  rg_server     = "mmanthe37-server-RG"
  rg_netwatcher = "NetworkWatcherRG"
  rg_iotc       = "IOTC"
  rg_2026       = "Mmanthe37-01_2026"
  rg_dashboards = "dashboards"

  # Common prefix for import block IDs
  sub_id = "/subscriptions/${var.subscription_id}"
}

###############################################################################
#
#  RESOURCE GROUPS  (11 total)
#
###############################################################################

resource "azurerm_resource_group" "main" {
  name     = local.rg_main
  location = "eastus"
  tags     = local.tags
}

import {
  to = azurerm_resource_group.main
  id = "${local.sub_id}/resourceGroups/${local.rg_main}"
}

resource "azurerm_resource_group" "func" {
  name     = local.rg_func
  location = local.location
  tags     = local.tags
}

import {
  to = azurerm_resource_group.func
  id = "${local.sub_id}/resourceGroups/${local.rg_func}"
}

resource "azurerm_resource_group" "ai_6339" {
  name     = local.rg_ai_6339
  location = local.location
  tags     = local.tags
}

import {
  to = azurerm_resource_group.ai_6339
  id = "${local.sub_id}/resourceGroups/${local.rg_ai_6339}"
}

resource "azurerm_resource_group" "ai_1484" {
  name     = local.rg_ai_1484
  location = local.location
  tags     = local.tags
}

import {
  to = azurerm_resource_group.ai_1484
  id = "${local.sub_id}/resourceGroups/${local.rg_ai_1484}"
}

resource "azurerm_resource_group" "alerts" {
  name     = local.rg_alerts
  location = "eastus"
  tags     = local.tags
}

import {
  to = azurerm_resource_group.alerts
  id = "${local.sub_id}/resourceGroups/${local.rg_alerts}"
}

resource "azurerm_resource_group" "default_eus2" {
  name     = local.rg_default
  location = local.location
  tags     = local.tags
}

import {
  to = azurerm_resource_group.default_eus2
  id = "${local.sub_id}/resourceGroups/${local.rg_default}"
}

resource "azurerm_resource_group" "server" {
  name     = local.rg_server
  location = local.location
  tags     = local.tags
}

import {
  to = azurerm_resource_group.server
  id = "${local.sub_id}/resourceGroups/${local.rg_server}"
}

resource "azurerm_resource_group" "netwatcher" {
  name     = local.rg_netwatcher
  location = local.location
  tags     = local.tags
}

import {
  to = azurerm_resource_group.netwatcher
  id = "${local.sub_id}/resourceGroups/${local.rg_netwatcher}"
}

resource "azurerm_resource_group" "iotc" {
  name     = local.rg_iotc
  location = local.location
  tags     = local.tags
}

import {
  to = azurerm_resource_group.iotc
  id = "${local.sub_id}/resourceGroups/${local.rg_iotc}"
}

resource "azurerm_resource_group" "rg_2026" {
  name     = local.rg_2026
  location = local.location
  tags     = local.tags
}

import {
  to = azurerm_resource_group.rg_2026
  id = "${local.sub_id}/resourceGroups/${local.rg_2026}"
}

resource "azurerm_resource_group" "dashboards" {
  name     = local.rg_dashboards
  location = "eastus"
  tags     = local.tags
}

import {
  to = azurerm_resource_group.dashboards
  id = "${local.sub_id}/resourceGroups/${local.rg_dashboards}"
}

###############################################################################
###############################################################################
#
#  Resource Group: m37-student-subscription  (54 resources — main)
#
###############################################################################
###############################################################################

# =============================================================================
# Networking — Virtual Networks
# =============================================================================

# NOTE: AVM VNet module uses AzAPI internally, not azurerm.
# Import addresses below are best-effort; verify after `terraform init`.

module "vnet_m37" {
  source  = "Azure/avm-res-network-virtualnetwork/azurerm"
  version = "~> 0.7"

  name      = "m37-virtual-network"
  parent_id = azurerm_resource_group.main.id
  location  = local.location

  address_space = ["10.0.0.0/16"]

  subnets = {
    default = {
      name                              = "default"
      address_prefixes                  = ["10.0.0.0/24"]
      private_endpoint_network_policies = "Disabled"
    }
  }

  tags = local.tags
}

import {
  to = module.vnet_m37.azapi_resource.vnet
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/virtualNetworks/m37-virtual-network"
}

import {
  to = module.vnet_m37.module.subnet["default"].azapi_resource.subnet[0]
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/virtualNetworks/m37-virtual-network/subnets/default"
}

module "vnet_mmanthe37" {
  source  = "Azure/avm-res-network-virtualnetwork/azurerm"
  version = "~> 0.7"

  name      = "mmanthe37Vnet"
  parent_id = azurerm_resource_group.main.id
  location  = local.location

  address_space = ["10.0.0.0/16"]

  subnets = {
    mmanthe37Subnet = {
      name                              = "mmanthe37Subnet"
      address_prefixes                  = ["10.0.0.0/24"]
      private_endpoint_network_policies = "Disabled"
    }
    mmanthe37AppSubnet = {
      name                              = "mmanthe37AppSubnet"
      address_prefixes                  = ["10.0.1.0/24"]
      private_endpoint_network_policies = "Disabled"
      delegations = [
        {
          name = "dlg-appServices"
          service_delegation = {
            name = "Microsoft.Web/serverFarms"
          }
        }
      ]
    }
    subnet0124 = {
      name                              = "subnet0124"
      address_prefixes                  = ["10.0.2.0/24"]
      private_endpoint_network_policies = "Disabled"
    }
  }

  tags = local.tags
}

import {
  to = module.vnet_mmanthe37.azapi_resource.vnet
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/virtualNetworks/mmanthe37Vnet"
}

import {
  to = module.vnet_mmanthe37.module.subnet["mmanthe37Subnet"].azapi_resource.subnet[0]
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/virtualNetworks/mmanthe37Vnet/subnets/mmanthe37Subnet"
}

import {
  to = module.vnet_mmanthe37.module.subnet["mmanthe37AppSubnet"].azapi_resource.subnet[0]
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/virtualNetworks/mmanthe37Vnet/subnets/mmanthe37AppSubnet"
}

import {
  to = module.vnet_mmanthe37.module.subnet["subnet0124"].azapi_resource.subnet[0]
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/virtualNetworks/mmanthe37Vnet/subnets/subnet0124"
}

# NOTE: The 3 NICs discovered are private endpoint NICs (auto-managed by PE resources).
# They should NOT be managed as standalone azurerm_network_interface resources.
# - mmanthe37DbEndpoint.nic.4d32d12f-872d-4ec0-a3a4-c3a6806a8c1d
# - mmanthe37-cache-privateEndpoint.nic.88e7b342-8ca1-4bef-bc9f-e1d38a165c81
# - m37keyvault.nic.7f2e1177-7e44-4515-8bd1-1687c4f07ffd

# =============================================================================
# Storage Accounts
# =============================================================================

module "storage_m37" {
  source  = "Azure/avm-res-storage-storageaccount/azurerm"
  version = "~> 0.4"

  name                = "m37studentsubscriptbf7c"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location

  account_tier               = "Standard"
  account_replication_type   = "LRS"
  account_kind               = "StorageV2"
  https_traffic_only_enabled = true
  min_tls_version            = "TLS1_2"

  tags = local.tags
}

import {
  to = module.storage_m37.azurerm_storage_account.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Storage/storageAccounts/m37studentsubscriptbf7c"
}

module "storage_mmanthe37" {
  source  = "Azure/avm-res-storage-storageaccount/azurerm"
  version = "~> 0.4"

  name                = "mmanthe37"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location

  account_tier               = "Standard"
  account_replication_type   = "RAGRS"
  account_kind               = "StorageV2"
  https_traffic_only_enabled = true
  is_hns_enabled             = true
  min_tls_version            = "TLS1_2"

  infrastructure_encryption_enabled = true
  queue_encryption_key_type         = "Account"
  table_encryption_key_type         = "Account"
  allow_nested_items_to_be_public   = true
  default_to_oauth_authentication   = true
  local_user_enabled                = true
  large_file_share_enabled          = true

  tags = local.tags
}

import {
  to = module.storage_mmanthe37.azurerm_storage_account.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Storage/storageAccounts/mmanthe37"
}

# =============================================================================
# Key Vault
# =============================================================================

module "keyvault_m37" {
  source  = "Azure/avm-res-keyvault-vault/azurerm"
  version = "~> 0.9"

  name                = "m37-keyvault"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location
  tenant_id           = var.tenant_id

  sku_name                       = "standard"
  purge_protection_enabled       = false
  soft_delete_retention_days     = 90
  legacy_access_policies_enabled = false # enables RBAC authorization

  tags = local.tags
}

import {
  to = module.keyvault_m37.azurerm_key_vault.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.KeyVault/vaults/m37-keyvault"
}

# =============================================================================
# SQL Server + Database
# =============================================================================

module "sql_server_mmanthe37" {
  source  = "Azure/avm-res-sql-server/azurerm"
  version = "~> 0.1"

  name                = "mmanthe37-server"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location

  administrator_login           = var.sql_admin_login # mmanthe37-server-admin
  administrator_login_password  = var.sql_admin_password
  server_version                = "12.0"
  public_network_access_enabled = true

  databases = {
    mmanthe37_database = {
      name           = "mmanthe37-database"
      sku_name       = "GP_S_Gen5_1"
      max_size_gb    = 32 # 34359738368 bytes ≈ 32 GB
      zone_redundant = false
    }
  }

  tags = local.tags
}

import {
  to = module.sql_server_mmanthe37.azurerm_mssql_server.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Sql/servers/mmanthe37-server"
}

import {
  to = module.sql_server_mmanthe37.module.database["mmanthe37_database"].azurerm_mssql_database.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Sql/servers/mmanthe37-server/databases/mmanthe37-database"
}

# =============================================================================
# App Service Plans
# =============================================================================

module "asp_b1" {
  source  = "Azure/avm-res-web-serverfarm/azurerm"
  version = "~> 0.4"

  name                = "ASP-m37studentsubscription-b653"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location

  os_type                = "Linux"
  sku_name               = "B1"
  zone_balancing_enabled = false
  worker_count           = 1

  tags = local.tags
}

import {
  to = module.asp_b1.azurerm_service_plan.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Web/serverFarms/ASP-m37studentsubscription-b653"
}

module "asp_flex" {
  source  = "Azure/avm-res-web-serverfarm/azurerm"
  version = "~> 0.4"

  name                = "ASP-m37studentsubscription-97d9"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location

  os_type                = "Linux"
  sku_name               = "FC1"
  zone_balancing_enabled = false
  worker_count           = 1

  tags = local.tags
}

import {
  to = module.asp_flex.azurerm_service_plan.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Web/serverFarms/ASP-m37studentsubscription-97d9"
}

# =============================================================================
# Web Apps
# =============================================================================

# NOTE: AVM web site module v0.15.x has a dapr_config validation bug.
# Using native azurerm_linux_web_app resource instead.
resource "azurerm_linux_web_app" "m37" {
  name                = "m37"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location
  service_plan_id     = module.asp_b1.resource_id

  site_config {}

  tags = local.tags
}

import {
  to = azurerm_linux_web_app.m37
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Web/sites/m37"
}

# NOTE: AVM web site module v0.15.x has a dapr_config validation bug.
# Using native azurerm_linux_web_app resource instead.
resource "azurerm_linux_web_app" "mmanthe37" {
  name                = "mmanthe37"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location
  service_plan_id     = module.asp_b1.resource_id

  site_config {}

  tags = local.tags
}

import {
  to = azurerm_linux_web_app.mmanthe37
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Web/sites/mmanthe37"
}

# =============================================================================
# Function App (main RG)
# =============================================================================

# NOTE: AVM web site module v0.15.x has a dapr_config validation bug.
# Using native azurerm_linux_function_app resource instead.
resource "azurerm_linux_function_app" "m37" {
  name                = "M37-function-app"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location
  service_plan_id     = module.asp_flex.resource_id

  storage_account_name          = module.storage_m37.resource.name
  storage_uses_managed_identity = true

  site_config {}

  tags = local.tags
}

import {
  to = azurerm_linux_function_app.m37
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Web/sites/M37-function-app"
}

# =============================================================================
# Redis Cache
# =============================================================================

module "redis_m37" {
  source  = "Azure/avm-res-cache-redis/azurerm"
  version = "~> 0.3"

  name                = "mmanthe37-cache"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location

  sku_name = "Basic"
  capacity = 0

  minimum_tls_version           = "1.2"
  public_network_access_enabled = false
  redis_version                 = "6"
  zones                         = []

  tags = local.tags
}

import {
  to = module.redis_m37.azurerm_redis_cache.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Cache/redis/mmanthe37-cache"
}

# =============================================================================
# Logic Apps (native azurerm — no AVM module)
# =============================================================================

# NOTE: id-governance and cost are AutomationTask Logic Apps (kind=AutomationTask)
# which are not supported by azurerm_logic_app_workflow. Managed outside Terraform.
# resource "azurerm_logic_app_workflow" "id_governance" { ... }
# resource "azurerm_logic_app_workflow" "cost" { ... }

resource "azurerm_logic_app_workflow" "m37_external_https" {
  name                = "m37-external-https"
  location            = local.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = local.tags
}

import {
  to = azurerm_logic_app_workflow.m37_external_https
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Logic/workflows/m37-external-https"
}

# =============================================================================
# Cognitive Services Accounts (main RG — 4 of 7)
# =============================================================================
# Projects are child resources and are excluded per requirements.

module "cognitive_openai" {
  source  = "Azure/avm-res-cognitiveservices-account/azurerm"
  version = "~> 0.6"

  name      = "M37-function-app-openai-b80b"
  parent_id = azurerm_resource_group.main.id
  location  = local.location
  kind      = "OpenAI"
  sku_name  = "S0"

  custom_subdomain_name = "m37-function-app-openai-b80b"

  tags = local.tags
}

import {
  to = module.cognitive_openai.azapi_resource.this[0]
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.CognitiveServices/accounts/M37-function-app-openai-b80b"
}

# NOTE: AIServices-kind accounts use native azurerm_cognitive_account resources
# instead of the AVM module. The AVM module uses AzAPI under the hood, which has
# a persistent "Missing Resource Identity After Update" bug for AIServices kind.
# The AVM module (kind=OpenAI) above is unaffected and remains as-is.

resource "azurerm_cognitive_account" "gandalf" {
  name                  = "m37-gandalf-brucelee-po-resource"
  resource_group_name   = azurerm_resource_group.main.name
  location              = local.location
  kind                  = "AIServices"
  sku_name              = "S0"
  custom_subdomain_name = "m37-gandalf-brucelee-po-resource"
  public_network_access_enabled = true
  project_management_enabled    = true

  identity {
    type = "SystemAssigned"
  }

  network_acls {
    default_action = "Allow"
  }

  tags = local.tags
}

import {
  to = azurerm_cognitive_account.gandalf
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.CognitiveServices/accounts/m37-gandalf-brucelee-po-resource"
}

resource "azurerm_cognitive_account" "funcapp_openai" {
  name                  = "m37-function-app-openai-resource"
  resource_group_name   = azurerm_resource_group.main.name
  location              = local.location
  kind                  = "AIServices"
  sku_name              = "S0"
  custom_subdomain_name = "m37-function-app-openai-resource"
  public_network_access_enabled = true
  project_management_enabled    = true

  identity {
    type = "SystemAssigned"
  }

  network_acls {
    default_action = "Allow"
  }

  tags = local.tags
}

import {
  to = azurerm_cognitive_account.funcapp_openai
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.CognitiveServices/accounts/m37-function-app-openai-resource"
}

resource "azurerm_cognitive_account" "ai_forge" {
  name                  = "m37-ai-forge-resource"
  resource_group_name   = azurerm_resource_group.main.name
  location              = local.location
  kind                  = "AIServices"
  sku_name              = "S0"
  custom_subdomain_name = "m37-ai-forge-resource"
  public_network_access_enabled = true
  project_management_enabled    = true

  identity {
    type = "SystemAssigned"
  }

  network_acls {
    default_action = "Allow"
  }

  tags = local.tags
}

import {
  to = azurerm_cognitive_account.ai_forge
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.CognitiveServices/accounts/m37-ai-forge-resource"
}

# =============================================================================
# Managed Identity (main RG — 1 of 4)
# =============================================================================

module "identity_mmanthe37" {
  source  = "Azure/avm-res-managedidentity-userassignedidentity/azurerm"
  version = "~> 0.4"

  name                = "mmanthe37-managed-id"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location

  tags = local.tags
}

import {
  to = module.identity_mmanthe37.azurerm_user_assigned_identity.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/mmanthe37-managed-id"
}

# =============================================================================
# Private DNS Zones
# =============================================================================

module "pdns_sql" {
  source  = "Azure/avm-res-network-privatednszone/azurerm"
  version = "~> 0.5"

  domain_name = "privatelink.database.windows.net"
  parent_id   = azurerm_resource_group.main.id

  virtual_network_links = {
    dblink = {
      vnetlinkname = "privatelink.database.windows.net-dblink"
      vnetid       = module.vnet_mmanthe37.resource_id
    }
  }

  tags = local.tags
}

import {
  to = module.pdns_sql.azapi_resource.private_dns_zone
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/privateDnsZones/privatelink.database.windows.net"
}

import {
  to = module.pdns_sql.module.virtual_network_links["dblink"].azapi_resource.private_dns_zone_network_link
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/privateDnsZones/privatelink.database.windows.net/virtualNetworkLinks/privatelink.database.windows.net-dblink"
}

module "pdns_redis" {
  source  = "Azure/avm-res-network-privatednszone/azurerm"
  version = "~> 0.5"

  domain_name = "privatelink.redis.cache.windows.net"
  parent_id   = azurerm_resource_group.main.id

  virtual_network_links = {
    applink = {
      vnetlinkname = "privatelink.redis.cache.windows.net-applink"
      vnetid       = module.vnet_mmanthe37.resource_id
    }
  }

  tags = local.tags
}

import {
  to = module.pdns_redis.azapi_resource.private_dns_zone
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/privateDnsZones/privatelink.redis.cache.windows.net"
}

import {
  to = module.pdns_redis.module.virtual_network_links["applink"].azapi_resource.private_dns_zone_network_link
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/privateDnsZones/privatelink.redis.cache.windows.net/virtualNetworkLinks/privatelink.redis.cache.windows.net-applink"
}

module "pdns_keyvault" {
  source  = "Azure/avm-res-network-privatednszone/azurerm"
  version = "~> 0.5"

  domain_name = "privatelink.vaultcore.azure.net"
  parent_id   = azurerm_resource_group.main.id

  virtual_network_links = {
    kvlink = {
      vnetlinkname = "qdzmupyuoohlm"
      vnetid       = module.vnet_mmanthe37.resource_id
    }
  }

  tags = local.tags
}

import {
  to = module.pdns_keyvault.azapi_resource.private_dns_zone
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/privateDnsZones/privatelink.vaultcore.azure.net"
}

import {
  to = module.pdns_keyvault.module.virtual_network_links["kvlink"].azapi_resource.private_dns_zone_network_link
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/privateDnsZones/privatelink.vaultcore.azure.net/virtualNetworkLinks/qdzmupyuoohlm"
}

# =============================================================================
# Private Endpoints (all on mmanthe37Vnet / mmanthe37Subnet)
# =============================================================================

module "pe_sql" {
  source  = "Azure/avm-res-network-privateendpoint/azurerm"
  version = "~> 0.2"

  name                   = "mmanthe37DbEndpoint"
  network_interface_name = null
  resource_group_name    = azurerm_resource_group.main.name
  location               = local.location

  # FIXME: verify subnet output path from AVM VNet module after init
  subnet_resource_id = module.vnet_mmanthe37.subnets["mmanthe37Subnet"].resource_id

  private_connection_resource_id = module.sql_server_mmanthe37.resource_id
  subresource_names              = ["sqlServer"]
  private_service_connection_name = "mmanthe37DbEndpoint"

  private_dns_zone_resource_ids = [module.pdns_sql.resource_id]
  private_dns_zone_group_name   = "default"

  tags = local.tags
}

import {
  to = module.pe_sql.azurerm_private_endpoint.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/privateEndpoints/mmanthe37DbEndpoint"
}

module "pe_redis" {
  source  = "Azure/avm-res-network-privateendpoint/azurerm"
  version = "~> 0.2"

  name                   = "mmanthe37-cache-privateEndpoint"
  network_interface_name = null
  resource_group_name    = azurerm_resource_group.main.name
  location               = local.location

  # FIXME: verify subnet output path from AVM VNet module after init
  subnet_resource_id = module.vnet_mmanthe37.subnets["mmanthe37Subnet"].resource_id

  private_connection_resource_id = module.redis_m37.resource_id
  subresource_names              = ["redisCache"]
  private_service_connection_name = "mmanthe37-cache-privateEndpoint"

  private_dns_zone_resource_ids = [module.pdns_redis.resource_id]
  private_dns_zone_group_name   = "default"

  tags = local.tags
}

import {
  to = module.pe_redis.azurerm_private_endpoint.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/privateEndpoints/mmanthe37-cache-privateEndpoint"
}

module "pe_keyvault" {
  source  = "Azure/avm-res-network-privateendpoint/azurerm"
  version = "~> 0.2"

  name                   = "m37keyvault"
  network_interface_name = null
  resource_group_name    = azurerm_resource_group.main.name
  location               = local.location

  # FIXME: verify subnet output path from AVM VNet module after init
  subnet_resource_id = module.vnet_mmanthe37.subnets["mmanthe37Subnet"].resource_id

  private_connection_resource_id = module.keyvault_m37.resource_id
  subresource_names              = ["vault"]
  private_service_connection_name = "m37keyvault_5eb8c140-4680-447a-989a-a23976e93027"

  private_dns_zone_resource_ids = [module.pdns_keyvault.resource_id]
  private_dns_zone_group_name   = "default"

  tags = local.tags
}

import {
  to = module.pe_keyvault.azurerm_private_endpoint.this
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Network/privateEndpoints/m37keyvault"
}

# =============================================================================
# IoT Central Application (m37-divider — in main RG)
# =============================================================================

resource "azurerm_iotcentral_application" "m37_divider" {
  name                = "m37-divider"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location
  sub_domain          = "m37-divider"

  display_name = "m37-divider"
  sku          = "ST2"

  tags = local.tags
}

import {
  to = azurerm_iotcentral_application.m37_divider
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.IoTCentral/iotApps/m37-divider"
}

# =============================================================================
# Cosmos DB — MongoDB vCore Cluster
# =============================================================================
# NOTE: azurerm_cosmosdb_mongo_cluster is not a valid resource type in the
# current azurerm provider. Use azapi_resource for import, or wait for
# provider support. Commented out for now.

# resource "azurerm_cosmosdb_mongo_cluster" "mongo_m37" {
#   name                = "m37-function-app-cosmosdbformongodb-aaef"
#   resource_group_name = azurerm_resource_group.main.name
#   location            = local.location
#
#   administrator_username = "whamdwfzhl87f3"
#   administrator_password = var.mongo_admin_password # FIXME: add var to variables.tf
#
#   shard_count            = 1
#   compute_tier           = "M10"
#   high_availability_mode = "Disabled"
#   storage_size_in_gb     = 128
#   public_network_access  = "Enabled"
#   version                = "8.0"
#
#   tags = local.tags
# }
#
# import {
#   to = azurerm_cosmosdb_mongo_cluster.mongo_m37
#   id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.DocumentDB/mongoClusters/m37-function-app-cosmosdbformongodb-aaef"
# }

# =============================================================================
# Purview Account
# =============================================================================

resource "azurerm_purview_account" "purview_m37" {
  name                = "m37-purview-resource"
  resource_group_name = azurerm_resource_group.main.name
  location            = "westus"

  managed_event_hub_enabled = false

  identity {
    type = "SystemAssigned"
  }

  tags = local.tags
}

import {
  to = azurerm_purview_account.purview_m37
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Purview/accounts/m37-purview-resource"
}

# =============================================================================
# Power BI Embedded
# =============================================================================

resource "azurerm_powerbi_embedded" "pbi_m37" {
  name                = "powerblembedded37"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location

  sku_name = "A1"
  mode     = "Gen2"
  administrators = [
    "mmanthe37@live.seminolestate.edu",
  ]

  tags = local.tags
}

import {
  to = azurerm_powerbi_embedded.pbi_m37
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.PowerBIDedicated/capacities/powerblembedded37"
}

# =============================================================================
# Event Grid System Topics
# =============================================================================

resource "azurerm_eventgrid_system_topic" "eventgrid_mmanthe37" {
  name                = "mmanthe37-6730771b-b436-4eaf-869c-3fee91d66505"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location

  source_arm_resource_id = module.storage_mmanthe37.resource_id
  topic_type             = "microsoft.storage.storageaccounts"

  tags = local.tags
}

import {
  to = azurerm_eventgrid_system_topic.eventgrid_mmanthe37
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.EventGrid/systemTopics/mmanthe37-6730771b-b436-4eaf-869c-3fee91d66505"
}

resource "azurerm_eventgrid_system_topic" "eventgrid_m37storage" {
  name                = "m37studentsubscriptbf7c-b9a0ad14-b693-4d42-a230-fc30511f5ec1"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location

  source_arm_resource_id = module.storage_m37.resource_id
  topic_type             = "microsoft.storage.storageaccounts"

  tags = local.tags
}

import {
  to = azurerm_eventgrid_system_topic.eventgrid_m37storage
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.EventGrid/systemTopics/m37studentsubscriptbf7c-b9a0ad14-b693-4d42-a230-fc30511f5ec1"
}

# =============================================================================
# Application Insights (main RG — 2 of 3)
# =============================================================================

resource "azurerm_application_insights" "appinsights_funcapp" {
  name                = "M37-function-app"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location
  application_type    = "web"

  workspace_id = module.law_m37.resource_id

  tags = local.tags
}

import {
  to = azurerm_application_insights.appinsights_funcapp
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Insights/components/M37-function-app"
}

resource "azurerm_application_insights" "appinsights_m37" {
  name                = "m37"
  resource_group_name = azurerm_resource_group.main.name
  location            = local.location
  application_type    = "web"

  workspace_id = module.law_m37.resource_id

  tags = local.tags
}

import {
  to = azurerm_application_insights.appinsights_m37
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Insights/components/m37"
}

# =============================================================================
# API Connections (Logic App dependencies)
# =============================================================================

resource "azurerm_api_connection" "arm" {
  name                = "arm"
  resource_group_name = azurerm_resource_group.main.name
  managed_api_id      = "${local.sub_id}/providers/Microsoft.Web/locations/${local.location}/managedApis/arm"
  display_name        = "Azure Resource Manager"
}

import {
  to = azurerm_api_connection.arm
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Web/connections/arm"
}

resource "azurerm_api_connection" "office365" {
  name                = "office365"
  resource_group_name = azurerm_resource_group.main.name
  managed_api_id      = "${local.sub_id}/providers/Microsoft.Web/locations/${local.location}/managedApis/office365"
  display_name        = "Office 365"
}

import {
  to = azurerm_api_connection.office365
  id = "${local.sub_id}/resourceGroups/${local.rg_main}/providers/Microsoft.Web/connections/office365"
}

###############################################################################
###############################################################################
#
#  Resource Group: m37azurevisualstudiofunc  (6 resources)
#
###############################################################################
###############################################################################

# =============================================================================
# App Service Plan (Flex Consumption)
# =============================================================================

module "asp_func_rg" {
  source  = "Azure/avm-res-web-serverfarm/azurerm"
  version = "~> 0.4"

  name                = "FLEX-m37-azure-visual-studio-function-app-cdf0"
  resource_group_name = azurerm_resource_group.func.name
  location            = local.location
  os_type                = "Linux"
  sku_name               = "FC1"
  zone_balancing_enabled = false
  worker_count           = 1
  tags                   = local.tags
}

import {
  to = module.asp_func_rg.azurerm_service_plan.this
  id = "${local.sub_id}/resourceGroups/${local.rg_func}/providers/Microsoft.Web/serverFarms/FLEX-m37-azure-visual-studio-function-app-cdf0"
}

# =============================================================================
# Function App
# =============================================================================

# NOTE: AVM web site module v0.15.x has a dapr_config validation bug.
# Using native azurerm_linux_function_app resource instead.
resource "azurerm_linux_function_app" "vs" {
  name                = "m37-azure-visual-studio-function-app"
  resource_group_name = azurerm_resource_group.func.name
  location            = local.location
  service_plan_id     = module.asp_func_rg.resource_id

  storage_account_name          = module.storage_func_rg.resource.name
  storage_uses_managed_identity = true

  site_config {}

  tags = local.tags
}

import {
  to = azurerm_linux_function_app.vs
  id = "${local.sub_id}/resourceGroups/${local.rg_func}/providers/Microsoft.Web/sites/m37-azure-visual-studio-function-app"
}

# =============================================================================
# Storage Account
# =============================================================================

module "storage_func_rg" {
  source  = "Azure/avm-res-storage-storageaccount/azurerm"
  version = "~> 0.4"

  name                = "m37azurevisualstudiofunc"
  resource_group_name = azurerm_resource_group.func.name
  location            = local.location

  account_tier               = "Standard"
  account_replication_type   = "LRS"
  account_kind               = "StorageV2" # upgraded from legacy "Storage"
  https_traffic_only_enabled = true
  min_tls_version            = "TLS1_0"
  shared_access_key_enabled  = false

  tags = local.tags
}

import {
  to = module.storage_func_rg.azurerm_storage_account.this
  id = "${local.sub_id}/resourceGroups/${local.rg_func}/providers/Microsoft.Storage/storageAccounts/m37azurevisualstudiofunc"
}

# =============================================================================
# Application Insights
# =============================================================================

resource "azurerm_application_insights" "appinsights_func" {
  name                = "m37azurevisualstudiofunc"
  resource_group_name = azurerm_resource_group.func.name
  location            = local.location
  application_type    = "web"
  workspace_id        = module.law_m37.resource_id
  tags                = local.tags
}

import {
  to = azurerm_application_insights.appinsights_func
  id = "${local.sub_id}/resourceGroups/${local.rg_func}/providers/Microsoft.Insights/components/m37azurevisualstudiofunc"
}

# =============================================================================
# Managed Identity (func RG — 2 of 4)
# =============================================================================

module "identity_func" {
  source  = "Azure/avm-res-managedidentity-userassignedidentity/azurerm"
  version = "~> 0.4"

  name                = "m37azurevisualstudiofunc-identities-82b550"
  resource_group_name = azurerm_resource_group.func.name
  location            = local.location
  tags                = local.tags
}

import {
  to = module.identity_func.azurerm_user_assigned_identity.this
  id = "${local.sub_id}/resourceGroups/${local.rg_func}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/m37azurevisualstudiofunc-identities-82b550"
}

###############################################################################
###############################################################################
#
#  Resource Group: rg-mmanthe37-6339  (4 resources — AI)
#
###############################################################################
###############################################################################

# 2 Cognitive Services accounts (+ their project child resources, which are skipped)

resource "azurerm_cognitive_account" "cog_6339" {
  name                  = "mmanthe37-6339-resource"
  resource_group_name   = azurerm_resource_group.ai_6339.name
  location              = local.location
  kind                  = "AIServices"
  sku_name              = "S0"
  custom_subdomain_name = "mmanthe37-6339-resource"
  public_network_access_enabled = true
  project_management_enabled    = true

  identity {
    type = "SystemAssigned"
  }

  network_acls {
    default_action = "Allow"
  }

  tags = local.tags
}

import {
  to = azurerm_cognitive_account.cog_6339
  id = "${local.sub_id}/resourceGroups/${local.rg_ai_6339}/providers/Microsoft.CognitiveServices/accounts/mmanthe37-6339-resource"
}

resource "azurerm_cognitive_account" "cog_development" {
  name                  = "m37-development-resource"
  resource_group_name   = azurerm_resource_group.ai_6339.name
  location              = local.location
  kind                  = "AIServices"
  sku_name              = "S0"
  custom_subdomain_name = "m37-development-resource"
  public_network_access_enabled = true
  project_management_enabled    = true

  identity {
    type = "SystemAssigned"
  }

  network_acls {
    default_action = "Allow"
  }

  tags = local.tags
}

import {
  to = azurerm_cognitive_account.cog_development
  id = "${local.sub_id}/resourceGroups/${local.rg_ai_6339}/providers/Microsoft.CognitiveServices/accounts/m37-development-resource"
}

###############################################################################
###############################################################################
#
#  Resource Group: rg-mmanthe37-1484  (2 resources — AI)
#
###############################################################################
###############################################################################

# 1 Cognitive Services account (+ its project child resource, which is skipped)

resource "azurerm_cognitive_account" "cog_ios_vibe" {
  name                  = "ios-vibe-code-app-devel-resource"
  resource_group_name   = azurerm_resource_group.ai_1484.name
  location              = local.location
  kind                  = "AIServices"
  sku_name              = "S0"
  custom_subdomain_name = "ios-vibe-code-app-devel-resource"
  public_network_access_enabled = true
  project_management_enabled    = true

  identity {
    type = "SystemAssigned"
  }

  network_acls {
    default_action = "Allow"
  }

  tags = local.tags
}

import {
  to = azurerm_cognitive_account.cog_ios_vibe
  id = "${local.sub_id}/resourceGroups/${local.rg_ai_1484}/providers/Microsoft.CognitiveServices/accounts/ios-vibe-code-app-devel-resource"
}

###############################################################################
###############################################################################
#
#  Resource Group: azureapp-auto-alerts-bccd64-mmanthe37_live_seminolestate_edu
#  (4 resources — monitoring + kusto)
#
###############################################################################
###############################################################################

# =============================================================================
# Action Group
# =============================================================================

resource "azurerm_monitor_action_group" "alert_action_group" {
  name                = "azureapp-auto"
  resource_group_name = azurerm_resource_group.alerts.name
  short_name          = "azureapp"

  tags = local.tags
}

import {
  to = azurerm_monitor_action_group.alert_action_group
  id = "${local.sub_id}/resourceGroups/${local.rg_alerts}/providers/Microsoft.Insights/actionGroups/azureapp-auto"
}

# =============================================================================
# Activity Log Alert — Service Health
# =============================================================================

resource "azurerm_monitor_activity_log_alert" "service_health" {
  name                = "Service Health issue in 'Azure for Students'"
  resource_group_name = azurerm_resource_group.alerts.name
  location            = "global"
  scopes              = ["${local.sub_id}"]

  criteria {
    category = "ServiceHealth"
  }

  action {
    action_group_id = azurerm_monitor_action_group.alert_action_group.id
  }

  tags = local.tags
}

import {
  to = azurerm_monitor_activity_log_alert.service_health
  id = "${local.sub_id}/resourceGroups/${local.rg_alerts}/providers/Microsoft.Insights/activityLogAlerts/Service Health issue in 'Azure for Students'"
}

# =============================================================================
# Kusto / Azure Data Explorer — mmanthe37 cluster (in alerts RG)
# =============================================================================

# =============================================================================
# Kusto / Azure Data Explorer — mmanthe37 cluster (in alerts RG)
# =============================================================================
# NOTE: Commented out — AVM Kusto module v0.1.0 has a bug where
# language_extensions is passed as an attribute instead of a block.
# Uncomment when the module is fixed or use a native azurerm_kusto_cluster.

# module "kusto_mmanthe37" {
#   source  = "Azure/avm-res-kusto-cluster/azurerm"
#   version = "~> 0.1"
#
#   name                = "mmanthe37"
#   resource_group_name = azurerm_resource_group.alerts.name
#   location            = local.location
#
#   sku = {
#     name     = "Standard_E2a_v4"
#     capacity = 2
#     tier     = "Standard"
#   }
#
#   tags = local.tags
# }
#
# import {
#   to = module.kusto_mmanthe37.azurerm_kusto_cluster.this
#   id = "${local.sub_id}/resourceGroups/${local.rg_alerts}/providers/Microsoft.Kusto/clusters/mmanthe37"
# }

# NOTE: 4th resource in this RG is a SaaS resource — not importable to Terraform.

###############################################################################
###############################################################################
#
#  Resource Group: DefaultResourceGroup-EUS2  (2 resources)
#
###############################################################################
###############################################################################

# =============================================================================
# Log Analytics Workspace
# =============================================================================

module "law_m37" {
  source  = "Azure/avm-res-operationalinsights-workspace/azurerm"
  version = "~> 0.5"

  name                = "DefaultWorkspace-aef65f68-df04-4e66-88a0-c7764d32b686-EUS2"
  resource_group_name = azurerm_resource_group.default_eus2.name
  location            = local.location

  log_analytics_workspace_sku               = "PerGB2018"
  log_analytics_workspace_retention_in_days = 30

  tags = local.tags
}

import {
  to = module.law_m37.azurerm_log_analytics_workspace.this
  id = "${local.sub_id}/resourceGroups/${local.rg_default}/providers/Microsoft.OperationalInsights/workspaces/DefaultWorkspace-aef65f68-df04-4e66-88a0-c7764d32b686-EUS2"
}

# FIXME: Verify the 2nd resource in DefaultResourceGroup-EUS2 (may be a Log Analytics Solution or data collection rule)

###############################################################################
###############################################################################
#
#  Resource Group: mmanthe37-server-RG  (2 resources)
#
###############################################################################
###############################################################################

# =============================================================================
# Kusto / Azure Data Explorer — m37dev cluster
# =============================================================================

# =============================================================================
# Kusto / Azure Data Explorer — m37dev cluster
# =============================================================================
# NOTE: Commented out — AVM Kusto module v0.1.0 has a bug where
# language_extensions is passed as an attribute instead of a block.
# Uncomment when the module is fixed or use a native azurerm_kusto_cluster.

# module "kusto_m37dev" {
#   source  = "Azure/avm-res-kusto-cluster/azurerm"
#   version = "~> 0.1"
#
#   name                = "m37dev"
#   resource_group_name = azurerm_resource_group.server.name
#   location            = local.location
#
#   sku = {
#     name     = "Standard_E2a_v4"
#     capacity = 2
#     tier     = "Standard"
#   }
#
#   tags = local.tags
# }
#
# import {
#   to = module.kusto_m37dev.azurerm_kusto_cluster.this
#   id = "${local.sub_id}/resourceGroups/${local.rg_server}/providers/Microsoft.Kusto/clusters/m37dev"
# }

# =============================================================================
# Data Factory
# =============================================================================

module "adf_m37" {
  source  = "Azure/avm-res-datafactory-factory/azurerm"
  version = "~> 0.1"

  name                = "mmanthe37-server-DF"
  resource_group_name = azurerm_resource_group.server.name
  location            = local.location

  tags = local.tags
}

import {
  to = module.adf_m37.azurerm_data_factory.this
  id = "${local.sub_id}/resourceGroups/${local.rg_server}/providers/Microsoft.DataFactory/factories/mmanthe37-server-DF"
}

###############################################################################
###############################################################################
#
#  Resource Group: NetworkWatcherRG  (1 resource)
#
###############################################################################
###############################################################################

resource "azurerm_network_watcher" "network_watcher_eus2" {
  name                = "NetworkWatcher_eastus2"
  resource_group_name = azurerm_resource_group.netwatcher.name
  location            = local.location

  tags = local.tags
}

import {
  to = azurerm_network_watcher.network_watcher_eus2
  id = "${local.sub_id}/resourceGroups/${local.rg_netwatcher}/providers/Microsoft.Network/networkWatchers/NetworkWatcher_eastus2"
}

###############################################################################
###############################################################################
#
#  Resource Group: IOTC  (1 resource)
#
###############################################################################
###############################################################################

resource "azurerm_iotcentral_application" "m37" {
  name                = "m37"
  resource_group_name = azurerm_resource_group.iotc.name
  location            = local.location
  sub_domain          = "m37"

  display_name = "m37-admin-app"
  sku          = "ST2"

  tags = local.tags
}

import {
  to = azurerm_iotcentral_application.m37
  id = "${local.sub_id}/resourceGroups/${local.rg_iotc}/providers/Microsoft.IoTCentral/iotApps/m37"
}

###############################################################################
###############################################################################
#
#  Resource Group: Mmanthe37-01_2026  (1 resource)
#
###############################################################################
###############################################################################

module "identity_2026" {
  source  = "Azure/avm-res-managedidentity-userassignedidentity/azurerm"
  version = "~> 0.4"

  name                = "Mmanthe37ResourceGroup"
  resource_group_name = azurerm_resource_group.rg_2026.name
  location            = local.location
  tags                = local.tags
}

import {
  to = module.identity_2026.azurerm_user_assigned_identity.this
  id = "${local.sub_id}/resourceGroups/${local.rg_2026}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/Mmanthe37ResourceGroup"
}

###############################################################################
###############################################################################
#
#  Resource Group: dashboards  (1 resource)
#
###############################################################################
###############################################################################

module "identity_dashboard" {
  source  = "Azure/avm-res-managedidentity-userassignedidentity/azurerm"
  version = "~> 0.4"

  name                = "m37-dashboard-id"
  resource_group_name = azurerm_resource_group.dashboards.name
  location            = local.location
  tags                = local.tags
}

import {
  to = module.identity_dashboard.azurerm_user_assigned_identity.this
  id = "${local.sub_id}/resourceGroups/${local.rg_dashboards}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/m37-dashboard-id"
}
