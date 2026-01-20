# First Command - Connection

az login

# Create resource group

az group create
--name dkim-project1
--location eastus

# Validate Deployment

templateFile = "C:\Users\David Kim\Desktop\Azure Project 1\ykim-armtemplate.json"

az deployment group validate
--resource-group dkim-project1
--template-file $templateFile
--parameters "@.\params.json"
--output table

# Deploy Template

az deployment group create
--resource-group dkim-project1
--template-file $templateFile
--parametes "@.\params.json"
--output table
