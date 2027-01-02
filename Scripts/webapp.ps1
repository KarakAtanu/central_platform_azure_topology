<#
This script creates an Azure Web App if it doesn't already exist.
Do not run the script file as a whole; instead, run it line by line or in sections to avoid unintended resource creation.
This file also contains the scripts to get existing Web App instances and their details.
#>
$appServicePlanName = "sp-shelfwise"
$webAppName = "webapp-shelfwise"
$location = "centralindia"
$resourceGroupName = "rg-shelfwise"
$acrName = "acrshelfwise"
$miName = "mi-shelfwise"
$imageName = "product-catalog-api"
$imageTag = "1.0.0"

# Create an App Service plan if it doesn't exist
az appservice plan create --name $appServicePlanName --resource-group $resourceGroupName --location $location --is-linux --sku P3V1 --number-of-workers 4

# Get reference to the Azure Container Registry
$acrId = az acr show --name $acrName --resource-group $resourceGroupName --query "id" --output tsv

# Assign AcrPull role to the managed identity
$principalId = az identity show --name $miName --resource-group $resourceGroupName --query "principalId" --output tsv
$id = az identity show --name $miName --resource-group $resourceGroupName --query "id" --output tsv
az role assignment create --assignee-object-id $principalId --assignee-principal-type ServicePrincipal --role "AcrPull" --scope $acrId

# Create the Web App if it doesn't exist
az webapp create `
    --name $webAppName `
    --resource-group $resourceGroupName `
    --plan $appServicePlanName `
    --container-image-name "acrshelfwise.azurecr.io/dev/product-catalog-api:1.0.0" `
    --assign-identity $id

# Configure the Web App to use the managed identity for pulling images from the ACR

az webapp config set `
    --name $webAppName `
    --resource-group $resourceGroupName `
    --acr-use-identity true `
    --acr-identity $id

# Configure health check for the Web App
az webapp config set `
    --name $webAppName `
    --resource-group $resourceGroupName `
    --generic-configurations "{'healthCheckPath':'/health/ready'}"

# Configure logging for the Web App container
az webapp log config `
    --name $webAppName `
    --resource-group $resourceGroupName `
    --docker-container-logging filesystem

# Check log stream for the Web App
az webapp log tail --name $webAppName --resource-group $resourceGroupName
