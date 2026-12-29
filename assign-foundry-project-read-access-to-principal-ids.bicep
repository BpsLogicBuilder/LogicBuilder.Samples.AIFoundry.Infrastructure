@description('Specifies the foundry project resource.')
param foundryProjectResourceName string

@description('Specifies the principal ids to assign permissions.')
param principalIds string[]

var foundryUserRoleDefinitionID string = '53ca6127-db72-4b80-b1b0-d745d6d5456d'

resource foundryProject 'Microsoft.CognitiveServices/accounts/projects@2026-09-01' existing = {
  name: foundryProjectResourceName
}

resource principalIdToFoundryRoleAssignment 'Microsoft.Authorization/roleAssignments@2022-04-01' = [for principalId in principalIds: {
  scope: foundryProject
  name: guid(foundryProject.id, principalId, foundryUserRoleDefinitionID) 
  properties: {
    roleDefinitionId: resourceId('Microsoft.Authorization/roleDefinitions', foundryUserRoleDefinitionID)
    principalId: principalId
    principalType: 'ServicePrincipal'
  }
}]