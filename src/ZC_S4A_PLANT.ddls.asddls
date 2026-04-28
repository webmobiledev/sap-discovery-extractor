@EndUserText.label: 'S4A Discovery Plant Projection'
@AccessControl.authorizationCheck: #CHECK
define view entity ZC_S4A_PLANT
  provider contract transactional_query
  as projection on ZI_S4A_PLANT
{
  key PlantId,
      CompanyCode,
      PlantName,
      Country,
      ValuationArea,
      PurchasingOrganization,
      _StorageLocation : redirected to ZC_S4A_STORAGELOCATION
}
