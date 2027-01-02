targetScope = 'resourceGroup'

param managedIdentityName string
param location string

resource managedIdentity 'Microsoft.ManagedIdentity/userAssignedIdentities@2025-05-31-preview' = {
  name: managedIdentityName
  location: location
}

output uamiId string = managedIdentity.id
output uamiPrincipalId string = managedIdentity.properties.principalId
output uamiClientId string = managedIdentity.properties.clientId
