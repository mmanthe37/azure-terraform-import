###############################################################################
# variables.tf — Input Variables
###############################################################################

# =============================================================================
# Core
# =============================================================================

variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "tenant_id" {
  description = "Azure AD tenant ID"
  type        = string
}

variable "location" {
  description = "Primary Azure region"
  type        = string
  default     = "eastus2"
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
  default     = {}
}

# =============================================================================
# SQL Server
# =============================================================================

variable "sql_admin_login" {
  description = "SQL Server administrator login name"
  type        = string
  default     = "sqladmin"
}

variable "sql_admin_password" {
  description = "SQL Server administrator password"
  type        = string
  sensitive   = true
  default     = null # TODO: Set via tfvars or environment variable
}

variable "sql_minimum_tls_version" {
  description = "Minimum TLS version for SQL Server"
  type        = string
  default     = "1.2"
}

# =============================================================================
# Key Vault
# =============================================================================

variable "key_vault_sku_name" {
  description = "SKU name for Key Vault (standard or premium)"
  type        = string
  default     = "standard"
}

# =============================================================================
# Redis Cache
# =============================================================================

variable "redis_sku_name" {
  description = "Redis Cache SKU (Basic, Standard, Premium)"
  type        = string
  default     = "Basic"
}

variable "redis_family" {
  description = "Redis Cache family (C for Basic/Standard, P for Premium)"
  type        = string
  default     = "C"
}

variable "redis_capacity" {
  description = "Redis Cache size (0-6 for C family, 1-5 for P family)"
  type        = number
  default     = 0
}

# =============================================================================
# Storage
# =============================================================================

variable "storage_replication_type_primary" {
  description = "Replication type for primary storage account"
  type        = string
  default     = "LRS"
}

variable "storage_replication_type_secondary" {
  description = "Replication type for secondary storage account"
  type        = string
  default     = "RAGRS"
}

# =============================================================================
# App Service
# =============================================================================

variable "app_service_sku_b1" {
  description = "SKU for the B1 App Service Plan"
  type        = string
  default     = "B1"
}
