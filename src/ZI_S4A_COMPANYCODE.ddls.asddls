@EndUserText.label: 'S4A Discovery Company Code Root'
@AccessControl.authorizationCheck: #CHECK
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel: {
  compositionRoot: true,
  transactionalProcessingDelegated: true
}
define root view entity ZI_S4A_COMPANYCODE
  as select from I_CompanyCode
  association [0..*] to ZI_S4A_PLANT as _Plant
    on $projection.CompanyCode = _Plant.CompanyCode
{
  key CompanyCode                            as CompanyCode,
      CompanyCodeName                        as CompanyCodeName,
      Country                                as Country,
      Currency                               as Currency,
      Language                               as Language,
      ChartOfAccounts                        as ChartOfAccounts,
      _Plant
}
