# Azure + Foundry Resource Export

Exported **2026-07-18** from:

| | |
|---|---|
| Source account | `shweta.bandwal@outlook.com` (trial — credit expiring 2026-07-18) |
| Subscription | Azure subscription 1 — `86b0e0df-9233-47e6-ab4d-eefacb4f1535` |
| Tenant | `30f14239-96bf-4975-9dff-daaa981210fc` |
| Region | eastus2 (a couple of vision resources in eastus) |

The export is packaged as **ARM templates** (per resource group) plus scripts, which is the
format the VS Code **Azure Resources** extension and the Azure CLI can redeploy directly into
your other account.

---

## What was exported

```
azure-and-foundry-export/
├── README.md                        <- this file
├── deploy-all-arm.ps1               <- recreates all 7 RGs + resources in the target account
├── recreate-model-deployments.ps1   <- recreates all 16 model deployments (run 2nd)
├── arm-templates/                   <- one ARM template (.json) per resource group
│   └── *.errors.txt                 <- what ARM export could NOT capture (read these)
├── foundry-deployments/             <- model deployments per Cognitive/Foundry account
│   ├── DEPLOYMENTS-SUMMARY.csv      <- human-readable list of all model deployments
│   └── cognitiveservices-accounts.json
├── foundry-agents/                  <- agent definitions pulled from each project's data plane
└── inventory/                       <- full raw resource + resource-group listing
```

## Resource groups captured (7)

| Resource group | Key contents |
|---|---|
| `rg-foundry-agent-demo-project` | Foundry (AIServices) account + project; models: gpt-4.1, gpt-5, gpt-image-2, text-embedding-3-small |
| `rg-foundry-hosted-agentframework-demos` | Foundry account + project, Log Analytics, App Insights; model: gpt-5.2 |
| `rg-foundry-iq-series` | Foundry + OpenAI accounts, storage, managed identity; gpt-4o-mini, text-embedding-3-large |
| `foundry-iq-series-rg` | Second IQ-series set (Foundry + OpenAI + storage + identity) |
| `rg-swap-ai-vision-project` | Foundry account, Computer Vision, Custom Vision, Logic App (+ plan + storage); gpt-5 |
| `rg-worksense-ai-project` | Foundry account + project; **claude-sonnet-4-6**, gpt-4o |
| `rg-azure-sre-agent` | Azure SRE Agent (Microsoft.App/agents), Log Analytics, App Insights |

Full model deployment list: **`foundry-deployments/DEPLOYMENTS-SUMMARY.csv`** (16 deployments).

---

## How to import into your OTHER Azure account

### Option A — Scripts (fastest)

```powershell
# 1. Sign in to the NEW account
az login
az account set --subscription "<NEW-SUBSCRIPTION-ID>"

# 2. From this folder, recreate all resource groups + resources
cd "C:\Users\swapl\OneDrive\Desktop\foundry-agent-demo-project\azure-and-foundry-export"
.\deploy-all-arm.ps1

# 3. Recreate the model deployments (Foundry/OpenAI models)
.\recreate-model-deployments.ps1
```

### Option B — VS Code (Azure Resources extension)

1. Install the **Azure Resources** + **Azure Resource Groups** extensions.
2. Sign in to the **target** account (bottom-left Azure icon → Sign in).
3. For each file in `arm-templates/`: open it, right-click → **Deploy to Resource Group…**,
   pick/create the target RG, confirm.
4. Then run `recreate-model-deployments.ps1` for the models.

### Option C — Per-RG CLI

```powershell
az group create -n rg-foundry-agent-demo-project -l eastus2
az deployment group create -g rg-foundry-agent-demo-project `
  --template-file arm-templates/rg-foundry-agent-demo-project.json
```

---

## ⚠️ Important limitations (please read before relying on this)

ARM export captures **infrastructure and configuration**, not runtime data. Expect to fix up:

1. **Model quota.** The target subscription must have quota for each model/capacity in
   `DEPLOYMENTS-SUMMARY.csv`. A fresh/trial sub often has *lower* limits — some capacities here
   are large (e.g. gpt-5.2 cap 15000, gpt-4o cap 23195, gpt-5 cap 6160). Lower `--sku-capacity`
   in `recreate-model-deployments.ps1` if a deployment fails with a quota error.
2. **`claude-sonnet-4-6`** (in worksense) is a Foundry Models marketplace model — the target
   account may need the marketplace offer enabled before it will deploy.
3. **Keys & secrets are NOT exported** (by design). New accounts get new keys/endpoints —
   update any app configs/connection strings after import.
4. **Data-plane content is NOT in ARM:** uploaded files, vector-store indexes, fine-tunes,
   prompt flows, and connections must be recreated manually. Foundry **agent** lists were
   exported but all projects returned **empty** (no persisted agents at export time).
5. **Sub-resources ARM skipped** are logged in `arm-templates/*.errors.txt` — mostly
   Foundry `computes`, RAI safety providers, project `workbenches`, Log Analytics `dataSources`,
   and App Insights pricing/analytics items. Recreate these in the portal if needed.
6. **Azure SRE Agent** (`Microsoft.App/agents`) is a preview resource type; redeploy may need
   the target region/subscription to have the SRE Agent preview enabled.
7. **Endpoints change.** All `*.cognitiveservices.azure.com` / `*.services.ai.azure.com`
   hostnames are name-based; if you keep the same resource names they’ll match, otherwise
   update client code.

## Not migrated automatically (do manually if you use them)
- Role assignments / RBAC, managed-identity federated credentials.
- Storage account *contents* (blobs/files) — only the account is templated. Use
  `az storage copy` / AzCopy to move blob data if any is needed.
- Logic App run history and API connections' authorized credentials.
