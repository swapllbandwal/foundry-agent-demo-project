# Recreate all Foundry/OpenAI model deployments in the TARGET account.
# Run AFTER the Cognitive Services / AIServices accounts exist (deploy ARM first).
# Adjust --sku-capacity if the target subscription has lower quota.

Write-Host "Deploying text-embedding-3-large (text-embedding-3-large 1) into iqs-ai-p2uahxsk26ulc"
az cognitiveservices account deployment create `
  --name "iqs-ai-p2uahxsk26ulc" `
  --resource-group "foundry-iq-series-rg" `
  --deployment-name "text-embedding-3-large" `
  --model-name "text-embedding-3-large" `
  --model-version "1" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 30

Write-Host "Deploying gpt-4o-mini (gpt-4o-mini 2024-07-18) into iqs-ai-p2uahxsk26ulc"
az cognitiveservices account deployment create `
  --name "iqs-ai-p2uahxsk26ulc" `
  --resource-group "foundry-iq-series-rg" `
  --deployment-name "gpt-4o-mini" `
  --model-name "gpt-4o-mini" `
  --model-version "2024-07-18" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 30

Write-Host "Deploying text-embedding-3-large (text-embedding-3-large 1) into iqs-openai-p2uahxsk26ulc"
az cognitiveservices account deployment create `
  --name "iqs-openai-p2uahxsk26ulc" `
  --resource-group "foundry-iq-series-rg" `
  --deployment-name "text-embedding-3-large" `
  --model-name "text-embedding-3-large" `
  --model-version "1" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 30

Write-Host "Deploying gpt-4o-mini (gpt-4o-mini 2024-07-18) into iqs-openai-p2uahxsk26ulc"
az cognitiveservices account deployment create `
  --name "iqs-openai-p2uahxsk26ulc" `
  --resource-group "foundry-iq-series-rg" `
  --deployment-name "gpt-4o-mini" `
  --model-name "gpt-4o-mini" `
  --model-version "2024-07-18" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 30

Write-Host "Deploying gpt-4.1 (gpt-4.1 2025-04-14) into foundry-agent-demo-proj-resource"
az cognitiveservices account deployment create `
  --name "foundry-agent-demo-proj-resource" `
  --resource-group "rg-foundry-agent-demo-project" `
  --deployment-name "gpt-4.1" `
  --model-name "gpt-4.1" `
  --model-version "2025-04-14" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 50

Write-Host "Deploying text-embedding-3-small (text-embedding-3-small 1) into foundry-agent-demo-proj-resource"
az cognitiveservices account deployment create `
  --name "foundry-agent-demo-proj-resource" `
  --resource-group "rg-foundry-agent-demo-project" `
  --deployment-name "text-embedding-3-small" `
  --model-name "text-embedding-3-small" `
  --model-version "1" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 120

Write-Host "Deploying gpt-image-2 (gpt-image-2 2026-04-21) into foundry-agent-demo-proj-resource"
az cognitiveservices account deployment create `
  --name "foundry-agent-demo-proj-resource" `
  --resource-group "rg-foundry-agent-demo-project" `
  --deployment-name "gpt-image-2" `
  --model-name "gpt-image-2" `
  --model-version "2026-04-21" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 10

Write-Host "Deploying gpt-5 (gpt-5 2025-08-07) into foundry-agent-demo-proj-resource"
az cognitiveservices account deployment create `
  --name "foundry-agent-demo-proj-resource" `
  --resource-group "rg-foundry-agent-demo-project" `
  --deployment-name "gpt-5" `
  --model-name "gpt-5" `
  --model-version "2025-08-07" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 50

Write-Host "Deploying gpt-5.2 (gpt-5.2 2025-12-11) into foundry-hosted-agentfra-resource"
az cognitiveservices account deployment create `
  --name "foundry-hosted-agentfra-resource" `
  --resource-group "rg-foundry-hosted-agentframework-demos" `
  --deployment-name "gpt-5.2" `
  --model-name "gpt-5.2" `
  --model-version "2025-12-11" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 15000

Write-Host "Deploying text-embedding-3-large (text-embedding-3-large 1) into iqs-ai-n5tkw7zlqwdxy"
az cognitiveservices account deployment create `
  --name "iqs-ai-n5tkw7zlqwdxy" `
  --resource-group "rg-foundry-iq-series" `
  --deployment-name "text-embedding-3-large" `
  --model-name "text-embedding-3-large" `
  --model-version "1" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 30

Write-Host "Deploying gpt-4o-mini (gpt-4o-mini 2024-07-18) into iqs-ai-n5tkw7zlqwdxy"
az cognitiveservices account deployment create `
  --name "iqs-ai-n5tkw7zlqwdxy" `
  --resource-group "rg-foundry-iq-series" `
  --deployment-name "gpt-4o-mini" `
  --model-name "gpt-4o-mini" `
  --model-version "2024-07-18" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 30

Write-Host "Deploying text-embedding-3-large (text-embedding-3-large 1) into iqs-openai-n5tkw7zlqwdxy"
az cognitiveservices account deployment create `
  --name "iqs-openai-n5tkw7zlqwdxy" `
  --resource-group "rg-foundry-iq-series" `
  --deployment-name "text-embedding-3-large" `
  --model-name "text-embedding-3-large" `
  --model-version "1" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 30

Write-Host "Deploying gpt-4o-mini (gpt-4o-mini 2024-07-18) into iqs-openai-n5tkw7zlqwdxy"
az cognitiveservices account deployment create `
  --name "iqs-openai-n5tkw7zlqwdxy" `
  --resource-group "rg-foundry-iq-series" `
  --deployment-name "gpt-4o-mini" `
  --model-name "gpt-4o-mini" `
  --model-version "2024-07-18" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 30

Write-Host "Deploying gpt-5 (gpt-5 2025-08-07) into swap-ai-vision-project-resource"
az cognitiveservices account deployment create `
  --name "swap-ai-vision-project-resource" `
  --resource-group "rg-swap-ai-vision-project" `
  --deployment-name "gpt-5" `
  --model-name "gpt-5" `
  --model-version "2025-08-07" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 6160

Write-Host "Deploying claude-sonnet-4-6 (claude-sonnet-4-6 1) into worksense-ai-project-resource"
az cognitiveservices account deployment create `
  --name "worksense-ai-project-resource" `
  --resource-group "rg-worksense-ai-project" `
  --deployment-name "claude-sonnet-4-6" `
  --model-name "claude-sonnet-4-6" `
  --model-version "1" `
  --model-format "Anthropic" `
  --sku-name "Standard" `
  --sku-capacity 250

Write-Host "Deploying gpt-4o (gpt-4o 2024-11-20) into worksense-ai-project-resource"
az cognitiveservices account deployment create `
  --name "worksense-ai-project-resource" `
  --resource-group "rg-worksense-ai-project" `
  --deployment-name "gpt-4o" `
  --model-name "gpt-4o" `
  --model-version "2024-11-20" `
  --model-format "OpenAI" `
  --sku-name "Standard" `
  --sku-capacity 23195

