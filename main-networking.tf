# =============================================================================
# NETWORKING - VNets, Subnets, Private DNS Zones, Private Endpoints
# =============================================================================

# --- Virtual Networks ---

module "vnet_m37" {
  source  = "Azure/avm-res-network-virtualnetwork/azurerm"
  version = "~> 0.7"

  name          = "m37-virtual-network"
  location      = var.primary_location
  parent_id     = local.resource_group_id
  address_space = ["10.0.0.0/16"]

  subnets = {
    "default" = {
      name                              = "default"
      address_prefixes                  = ["10.0.0.0/24"]
      private_endpoint_network_policies = "Disabled"
    }
  }

  tags = var.tags
}

module "vnet_mmanthe37" {
  source  = "Azure/avm-res-network-virtualnetwork/azurerm"
  version = "~> 0.7"

  name          = "mmanthe37Vnet"
  location      = var.primary_location
  parent_id     = local.resource_group_id
  address_space = ["10.0.0.0/16"]

  subnets = {
    "subnet0124" = {
      name                              = "subnet0124"
      address_prefixes                  = ["10.0.2.0/24"]
      private_endpoint_network_policies = "Disabled"
    }
    "mmanthe37Subnet" = {
      name                              = "mmanthe37Subnet"
      address_prefixes                  = ["10.0.0.0/24"]
      private_endpoint_network_policies = "Disabled"
    }
    "mmanthe37AppSubnet" = {
      name                              = "mmanthe37AppSubnet"
      address_prefixes                  = ["10.0.1.0/24"]
      private_endpoint_network_policies = "Disabled"
    }
  }

  tags = var.tags
}

# --- Private DNS Zones ---

module "dns_zone_sql" {
  source  = "Azure/avm-res-network-privatednszone/azurerm"
  version = "~> 0.5"

  domain_name = "privatelink.database.windows.net"
  parent_id   = local.resource_group_id

  virtual_network_links = {
    "dblink" = {
      vnetlinkname       = "privatelink.database.windows.net-dblink"
      virtual_network_id = module.vnet_mmanthe37.resource_id
    }
  }

  tags = var.tags
}

module "dns_zone_redis_cache" {
  source  = "Azure/avm-res-network-privatednszone/azurerm"
  version = "~> 0.5"

  domain_name = "privatelink.redis.cache.windows.net"
  parent_id   = local.resource_group_id

  virtual_network_links = {
    "applink" = {
      vnetlinkname       = "privatelink.redis.cache.windows.net-applink"
      virtual_network_id = module.vnet_mmanthe37.resource_id
    }
  }

  tags = var.tags
}

module "dns_zone_redis_azure" {
  source  = "Azure/avm-res-network-privatednszone/azurerm"
  version = "~> 0.5"

  domain_name = "privatelink.redis.azure.net"
  parent_id   = local.resource_group_id

  virtual_network_links = {
    "link" = {
      vnetlinkname       = "hqzgttv2ujnzs"
      virtual_network_id = module.vnet_mmanthe37.resource_id
    }
  }

  tags = var.tags
}

module "dns_zone_keyvault" {
  source  = "Azure/avm-res-network-privatednszone/azurerm"
  version = "~> 0.5"

  domain_name = "privatelink.vaultcore.azure.net"
  parent_id   = local.resource_group_id

  virtual_network_links = {
    "link" = {
      vnetlinkname       = "qdzmupyuoohlm"
      virtual_network_id = module.vnet_mmanthe37.resource_id
    }
  }

  tags = var.tags
}

# --- Private Endpoints ---

module "pe_sql" {
  source  = "Azure/avm-res-network-privateendpoint/azurerm"
  version = "~> 0.1"

  name                           = "mmanthe37DbEndpoint"
  network_interface_name         = ""
  location                       = var.primary_location
  resource_group_name            = var.resource_group_name
  subnet_resource_id             = module.vnet_mmanthe37.subnets["mmanthe37Subnet"].resource_id
  private_connection_resource_id = module.sql_server.resource_id
  subresource_names              = ["sqlServer"]

  private_service_connection_name = "mmanthe37DbEndpoint"

  private_dns_zone_group_name   = "default"
  private_dns_zone_resource_ids = [module.dns_zone_sql.resource_id]

  tags = var.tags
}

module "pe_redis" {
  source  = "Azure/avm-res-network-privateendpoint/azurerm"
  version = "~> 0.1"

  name                           = "mmanthe37-cache-privateEndpoint"
  network_interface_name         = ""
  location                       = var.primary_location
  resource_group_name            = var.resource_group_name
  subnet_resource_id             = module.vnet_mmanthe37.subnets["mmanthe37Subnet"].resource_id
  private_connection_resource_id = module.redis.resource_id
  subresource_names              = ["redisCache"]

  private_service_connection_name = "mmanthe37-cache-privateEndpoint"

  private_dns_zone_group_name   = "default"
  private_dns_zone_resource_ids = [module.dns_zone_redis_cache.resource_id]

  tags = var.tags
}

module "pe_keyvault" {
  source  = "Azure/avm-res-network-privateendpoint/azurerm"
  version = "~> 0.1"

  name                           = "m37keyvault"
  network_interface_name         = ""
  location                       = var.primary_location
  resource_group_name            = var.resource_group_name
  subnet_resource_id             = module.vnet_mmanthe37.subnets["mmanthe37Subnet"].resource_id
  private_connection_resource_id = module.keyvault_eastus2.resource_id
  subresource_names              = ["vault"]

  private_service_connection_name = "m37keyvault_5eb8c140-4680-447a-989a-a23976e93027"

  private_dns_zone_group_name   = "default"
  private_dns_zone_resource_ids = [module.dns_zone_keyvault.resource_id]

  tags = var.tags
}
