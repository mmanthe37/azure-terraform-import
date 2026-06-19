variable "subscription_id" {
  type        = string
  description = "The Azure subscription ID"
}

variable "tenant_id" {
  type        = string
  description = "The Azure AD tenant ID"
}

variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
  default     = "m37-student-subscription"
}

variable "primary_location" {
  type        = string
  description = "Primary Azure region"
  default     = "eastus2"
}

variable "secondary_location" {
  type        = string
  description = "Secondary Azure region"
  default     = "eastus"
}

variable "tertiary_location" {
  type        = string
  description = "Tertiary Azure region"
  default     = "westus3"
}

variable "sql_admin_login" {
  type        = string
  description = "SQL Server administrator login"
  default     = "mmanthe37-server-admin"
}

variable "sql_admin_password" {
  type        = string
  description = "SQL Server administrator password"
  sensitive   = true
}

variable "cosmos_mongo_admin_login" {
  type        = string
  description = "Cosmos DB for MongoDB vCore administrator login"
  default     = "cosmosadmin"
}

variable "cosmos_mongo_admin_password" {
  type        = string
  description = "Cosmos DB for MongoDB vCore administrator password"
  sensitive   = true
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to resources"
  default     = {}
}
