# =============================================================================
# OUTPUTS
# =============================================================================

# --- Networking ---
output "vnet_m37_id" {
  value = module.vnet_m37.resource_id
}

output "vnet_mmanthe37_id" {
  value = module.vnet_mmanthe37.resource_id
}

# --- Data ---
output "sql_server_id" {
  value = module.sql_server.resource_id
}

output "redis_id" {
  value = module.redis.resource_id
}

output "storage_mmanthe37_id" {
  value = module.storage_mmanthe37.resource_id
}

output "storage_tfstate_id" {
  value = module.storage_tfstate.resource_id
}

# --- Security ---
output "keyvault_eastus2_id" {
  value = module.keyvault_eastus2.resource_id
}

output "keyvault_eastus_id" {
  value = module.keyvault_eastus.resource_id
}

output "identity_runtime_id" {
  value = module.identity_runtime.resource_id
}

output "identity_cicd_id" {
  value = module.identity_cicd.resource_id
}

# --- Compute ---
output "webapp_m37_id" {
  value = module.webapp_m37.resource_id
}

output "funcapp_m37_id" {
  value = module.funcapp_m37.resource_id
}

# --- AI ---
output "openai_funcapp_id" {
  value = module.openai_funcapp.resource_id
}

# --- Monitoring ---
output "appinsights_funcapp_connection_string" {
  value     = module.appinsights_funcapp.connection_string
  sensitive = true
}

# --- Other ---
output "acr_login_server" {
  value = module.acr.resource.login_server
}
