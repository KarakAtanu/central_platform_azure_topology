<#

This script creates a managed identity if it doesn't already exist.
Do not run the script file as a whole; instead, run it line by line or in sections to avoid unintended resource creation.
This file also contains the scripts to get existing managed identities and their details.
#>

$miName = "mi-shelfwise"
$location = "centralindia"
$resourceGroupName = "rg-shelfwise"

# Create the managed identity if it doesn't exist
az identity create --name $miName --resource-group $resourceGroupName --location $location

# Get the details of the managed identity
az identity show --name $miName --resource-group $resourceGroupName

