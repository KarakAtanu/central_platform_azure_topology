targetScope = 'resourceGroup'

param kvName string
param location string = resourceGroup().location

resource kv 'Microsoft.KeyVault/vaults@2026-10-01-preview' = {
  name: kvName
  location: location
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    sku: {
      family: 'A'
      name: 'standard'
    }
    tenantId: subscription().tenantId
    enableSoftDelete: true
  }
}

output vaultUri string = kv.properties.vaultUri
