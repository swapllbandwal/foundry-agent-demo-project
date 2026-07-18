# =====================================================================
# deploy-all-arm.ps1
# Re-creates every resource group + its ARM template in a TARGET account.
# Run this AFTER: az login  (into the NEW account) and az account set --subscription <new-sub-id>
# Then run: .\recreate-model-deployments.ps1  to add the model deployments.
# =====================================================================

$ErrorActionPreference = "Stop"
$location = "eastus2"   # change if the target subscription lacks quota in eastus2

# resourceGroupName -> arm template file
$map = [ordered]@{
  "rg-swap-ai-vision-project"              = "arm-templates/rg-swap-ai-vision-project.json"
  "rg-worksense-ai-project"                = "arm-templates/rg-worksense-ai-project.json"
  "rg-foundry-hosted-agentframework-demos"= "arm-templates/rg-foundry-hosted-agentframework-demos.json"
  "rg-foundry-iq-series"                   = "arm-templates/rg-foundry-iq-series.json"
  "foundry-iq-series-rg"                   = "arm-templates/foundry-iq-series-rg.json"
  "rg-foundry-agent-demo-project"          = "arm-templates/rg-foundry-agent-demo-project.json"
  "rg-azure-sre-agent"                     = "arm-templates/rg-azure-sre-agent.json"
}

Write-Host "Target subscription:" (az account show --query name -o tsv)
Write-Host ""

foreach ($rg in $map.Keys) {
  $tpl = $map[$rg]
  Write-Host "=== $rg  <-  $tpl ===" -ForegroundColor Cyan
  az group create --name $rg --location $location | Out-Null
  az deployment group create `
    --resource-group $rg `
    --template-file $tpl `
    --name ("import-" + (Get-Date -Format "yyyyMMddHHmmss"))
  if ($LASTEXITCODE -ne 0) {
    Write-Warning "Deployment for $rg reported errors - review output above (some data-plane sub-resources may need manual fixes)."
  }
}

Write-Host ""
Write-Host "ARM deploy pass complete. Next: .\recreate-model-deployments.ps1" -ForegroundColor Green
