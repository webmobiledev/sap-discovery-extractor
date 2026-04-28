@EndUserText.label: 'S4A Discovery Plant Root'
@AccessControl.authorizationCheck: #CHECK
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel: {
  transactionalProcessingDelegated: true
}
define view entity ZI_S4A_PLANT
  as select from I_Plant
  association [0..*] to ZI_S4A_STORAGELOCATION as _StorageLocation
    on  $projection.PlantId     = _StorageLocation.PlantId
    and $projection.CompanyCode = _StorageLocation.CompanyCode
{
  key Plant                                  as PlantId,
      CompanyCode                            as CompanyCode,
      PlantName                              as PlantName,
      Country                                as Country,
      ValuationArea                          as ValuationArea,
      PurchasingOrganization                 as PurchasingOrganization,
      _StorageLocation
}
