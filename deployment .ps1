$ErrorActionPreference = "Stop"

$RG = "dkim-project1-arm"
$LOC = "eastus"

Write-Host "Using subscription:" -ForegroundColor Cyan
az account show --output table

Write-Host "Creating resource group $RG in $LOC" -ForegroundColor Cyan
az group create --name $RG --location $LOC | Out-Null

Write-Host "Validating template" -ForegroundColor Cyan
az deployment group validate `
    --resource-group $RG `
    --template-file .\main.json `
    --parameters .\parameters.json `
    --output table

Write-Host "Deploying" -ForegroundColor Cyan
az deployment group create `
    --resource-group $RG `
    --template-file .\main.json `
    --parameters .\parameters.json `
    --output table

Write-Host "Deployment complete" -ForegroundColor Green
