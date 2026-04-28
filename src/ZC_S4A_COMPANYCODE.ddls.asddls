@EndUserText.label: 'S4A Discovery Company Code Projection'
@AccessControl.authorizationCheck: #CHECK
define root view entity ZC_S4A_COMPANYCODE
  provider contract transactional_query
  as projection on ZI_S4A_COMPANYCODE
{
  key CompanyCode,
      CompanyCodeName,
      Country,
      Currency,
      Language,
      ChartOfAccounts,
      _Plant : redirected to ZC_S4A_PLANT
}
