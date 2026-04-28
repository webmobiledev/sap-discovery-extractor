@EndUserText.label: 'S4A Discovery Storage Location Root'
@AccessControl.authorizationCheck: #CHECK
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.transactionalProcessingDelegated: true
define view entity ZI_S4A_STORAGELOCATION
  as select from I_StorageLocation
{
  key Plant                                  as PlantId,
  key StorageLocation                        as StorageLocation,
      CompanyCode                            as CompanyCode,
      StorageLocationName                    as StorageLocationName,
      SalesOrganization                      as SalesOrganization,
      DistributionChannel                    as DistributionChannel
}
