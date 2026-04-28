@EndUserText.label: 'S4A Discovery Storage Location Projection'
@AccessControl.authorizationCheck: #CHECK
define view entity ZC_S4A_STORAGELOCATION
  provider contract transactional_query
  as projection on ZI_S4A_STORAGELOCATION
{
  key PlantId,
  key StorageLocation,
      CompanyCode,
      StorageLocationName,
      SalesOrganization,
      DistributionChannel
}
