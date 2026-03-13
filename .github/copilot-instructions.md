# Copilot Instructions — azure-terraform-import

## Project Context

This is a **Terraform import project** managing ~78 live Azure resources across 11 resource groups on an Azure for Students subscription. All resources were imported from existing infrastructure — not created by Terraform. The primary goal is state parity with zero destroys, not greenfield provisioning.

## Commands

```bash
# Terraform is installed via tfenv — may need PATH
export PATH="/opt/homebrew/Cellar/tfenv/3.0.0/bin:$PATH"

terraform init          # Downloads modules + configures remote backend
terraform plan          # Expect 2 cosmetic changes (FC1 ASP worker_count)
terraform apply         # Zero destroys on real infrastructure
terraform state list    # 194 resources in state
```

There are no tests, linters, or CI pipelines.

## Architecture

**Single-file layout**: All 24 modules, 36 native resources, and 68 import blocks live in `main.tf` (~1550 lines), organized in labeled sections by resource type.

**Module strategy — AVM first, native fallback**: Azure Verified Modules (AVM) from `Azure/avm-res-*/azurerm` are preferred. Native `azurerm_*` resources are used only when AVM has bugs:
- `azurerm_linux_web_app` / `azurerm_linux_function_app` — AVM web site module v0.15.x has a `dapr_config` null validation bug
- `azurerm_cognitive_account` for 6 AIServices accounts — AzAPI provider 2.8.0 has a "Missing Resource Identity After Update" bug on AIServices kind
- AVM is used successfully for the 1 OpenAI-kind cognitive account

**Remote state**: Stored in Azure Blob (`mmanthe37tfstate` storage account, `tfstate` container) with Entra ID auth (`use_azuread_auth = true`). The user's identity needs Storage Blob Data Contributor on that account.

**Commented-out resources**: Kusto clusters (~line 1340s, 1420s) and Cosmos MongoDB vCore (~line 890s) are commented out due to AVM/provider gaps. Don't uncomment without checking if upstream bugs are fixed.

## Key Conventions

### Import blocks are permanent
Every managed resource has a corresponding `import {}` block directly below it. Terraform ignores these after first import — they serve as documentation of the ARM resource ID. Don't remove them.

### AVM module quirks to remember
- **VNet module uses AzAPI internally**, not azurerm. Import addresses need `module.vnet_x.azapi_resource.vnet` not `azurerm_virtual_network`.
- **Private Endpoint `network_interface_name`** must be `null` (not omitted) to avoid forced replacement. The AVM PE module maps this to `custom_network_interface_name`.
- **ASP `worker_count`** must be `1` (AVM minimum). FC1 Flex Consumption plans report `0` in Azure, creating permanent 2-change cosmetic drift. This is expected.
- **Cognitive AIServices** require `custom_subdomain_name` + `network_acls` + `managed_identities` together. Setting subdomain without the others triggers cascading errors.
- **Cognitive `project_management_enabled = true`** is required for any AIServices account that has nested AI Foundry projects. Without it, Terraform attempts destroy+recreate which fails.

### Student subscription constraints
- B1 App Service Plans: `worker_count = 1` max (quota limit, AVM defaults to 3)
- Basic C0 Redis: `zones = []` required (no availability zone support)
- AutomationTask Logic Apps (`kind=AutomationTask`) cannot be managed — `azurerm_logic_app_workflow` has no `kind` attribute

### Secrets handling
- `terraform.tfvars` is gitignored and contains the actual SQL password
- Prefer `TF_VAR_sql_admin_password` environment variable over tfvars for sensitive values
- `terraform.tfvars.example` is committed with placeholder values

## Provider Versions

- **azurerm ~> 4.0** (currently 4.64.0)
- **azapi** (currently 2.8.0) — pulled in by AVM modules, has known AIServices bug
- **Terraform >= 1.11.4** — required for AVM SQL module ephemeral variables
