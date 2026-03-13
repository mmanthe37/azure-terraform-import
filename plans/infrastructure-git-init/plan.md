# Infrastructure Git Init & State Management

**Branch:** `feat/infrastructure-git-init`
**Description:** Initialize the azure-terraform-import project as a git repository with remote state, secrets management, and CI/CD foundation

## Goal
The Terraform import of 78 Azure resources is complete (194 resources in state, 0 destroys), but the project has no version control, remote state backend, or secrets management. This plan establishes the project as a proper git-managed IaC repository with secure state storage and a clean commit history.

## Implementation Steps

### Step 1: Git Init & Secrets Cleanup
**Files:** `.gitignore`, `terraform.tfvars`, `terraform.tfvars.example`, `providers.tf`
**What:** Initialize git repo, create a comprehensive `.gitignore` (tfstate, .terraform/, *.tfvars, *.bak), scrub any hardcoded secrets from tracked files, and ensure `terraform.tfvars.example` has only placeholder values. Move the SQL admin password to an environment variable (`TF_VAR_sql_admin_password`).
**Testing:** `git status` shows no sensitive files staged; `grep -r "secret\|password\|key" *.tf` returns only variable references, not values.

### Step 2: Remote State Backend (Azure Storage)
**Files:** `providers.tf`, `backend.tf`
**What:** Create an Azure Storage Account for Terraform state (`m37tfstate` in a dedicated RG), configure the `azurerm` backend block, and migrate local state with `terraform init -migrate-state`. Enable blob versioning and soft delete for state recovery.
**Testing:** `terraform state list` returns 194 resources after migration; local `terraform.tfstate` is empty or removed; Azure Storage blob `terraform.tfstate` exists.

### Step 3: Documentation & Initial Commit
**Files:** `README.md`, `docs/EXPORTED-ARCHITECTURE.md`, `docs/exported-resources.json`
**What:** Write a README covering: project purpose, resource inventory (78 resources / 11 RGs), prerequisites (Terraform 1.11+, az CLI), how to init/plan/apply, known limitations (Kusto AVM bug, Cosmos MongoDB vCore gap, 2 AutomationTask Logic Apps unmanaged). Commit everything as the initial commit.
**Testing:** `git log` shows clean initial commit; `terraform plan` still shows 0 to add, 2 to change (FC1 ASP cosmetic drift), 0 to destroy.

### Step 4: Graph API App Registration & Consent [NEEDS CLARIFICATION]
**Files:** `manifest.json` (existing), new `scripts/grant-graph-consent.sh`
**What:** The `m37-admin-tool` app registration (App ID: `cb4bcaf8-...`) was created but admin consent was denied (requires Global Admin). Create a script that: (1) checks current consent status, (2) generates the admin consent URL for IT, (3) tests token acquisition after consent is granted. Also document which Graph API permissions are needed and why.
**Testing:** After IT grants consent: `az ad app permission list-grants --id cb4bcaf8-...` shows granted permissions; `curl -H "Authorization: Bearer $TOKEN" https://graph.microsoft.com/v1.0/users` returns user data.
