# =============================================================================
# DATA - SQL Server, Redis, Cosmos DB, Storage Accounts
# =============================================================================

# --- SQL Server + Database ---

module "sql_server" {
  source  = "Azure/avm-res-sql-server/azurerm"
  version = "~> 0.1"

  name                = "mmanthe37-server"
  location            = var.primary_location
  resource_group_name = var.resource_group_name
  server_version      = "12.0"

  administrator_login          = var.sql_admin_login
  administrator_login_password = var.sql_admin_password

  databases = {
    "mmanthe37-database" = {
      name     = "mmanthe37-database"
      sku_name = "GP_S_Gen5_1"
    }
  }

  tags = var.tags
}

# --- Redis Cache ---

module "redis" {
  source  = "Azure/avm-res-cache-redis/azurerm"
  version = "~> 0.4"

  name                = "mmanthe37-cache"
  location            = var.primary_location
  resource_group_name = var.resource_group_name

  sku_name      = "Basic"
  capacity      = 0
  redis_version = "6"
  zones         = []

  tags = var.tags
}

# --- Cosmos DB for MongoDB (vCore) ---

module "cosmos_mongo" {
  source  = "Azure/avm-res-documentdb-mongocluster/azurerm"
  version = "~> 0.1"

  name                         = "m37-function-app-cosmosdbformongodb-aaef"
  location                     = var.primary_location
  resource_group_name          = var.resource_group_name
  administrator_login          = var.cosmos_mongo_admin_login
  administrator_login_password = var.cosmos_mongo_admin_password

  tags = var.tags
}

# --- Storage Accounts ---

module "storage_mmanthe37" {
  source  = "Azure/avm-res-storage-storageaccount/azurerm"
  version = "~> 0.6"

  name                     = "mmanthe37"
  location                 = var.primary_location
  resource_group_name      = var.resource_group_name
  account_replication_type = "RAGRS"
  account_kind             = "StorageV2"
  account_tier             = "Standard"

  tags = var.tags
}

module "storage_funcapp" {
  source  = "Azure/avm-res-storage-storageaccount/azurerm"
  version = "~> 0.6"

  name                     = "m37studentsubscriptbf7c"
  location                 = var.primary_location
  resource_group_name      = var.resource_group_name
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  account_tier             = "Standard"

  tags = var.tags
}

module "storage_tfstate" {
  source  = "Azure/avm-res-storage-storageaccount/azurerm"
  version = "~> 0.6"

  name                     = "mmanthe37tfstate"
  location                 = var.secondary_location
  resource_group_name      = var.resource_group_name
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  account_tier             = "Standard"

  tags = var.tags
}
