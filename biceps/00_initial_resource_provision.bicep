targetScope = 'subscription'

param resourceGroupName string
param location string
param managedIdentityName string
param acrName string
param acrReplicaLocation string
param kvName string

resource group 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: resourceGroupName
  location: location
}

module managedIdentity './modules/managedIdentity.bicep' = {
  scope: group
  params: {
    managedIdentityName: managedIdentityName
    location: group.location
  }
}

module acr './modules/acr.bicep' = {
  scope: group
  params: {
    acrName: acrName
    acrReplicaLocation: acrReplicaLocation
  }
}

module kv './modules/kv.bicep' = {
  scope: group
  params: {
    kvName: kvName
    location: group.location
  }
}

output resourceGroupName string = resourceGroupName
output uamiId string = managedIdentity.outputs.uamiId
output uamiPrincipalId string = managedIdentity.outputs.uamiPrincipalId
output uamiClientId string = managedIdentity.outputs.uamiClientId
output acrLoginServer string = acr.outputs.acrLoginServer
output kvUri string = kv.outputs.vaultUri
