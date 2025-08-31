
@EndUserText.label: 'PR Spend Query'
@Analytics.query: true
define view entity ZC_PR_SPEND_QUERY
  as projection on ZI_PR_SPEND_CUBE
{
  CreatedBy,
  CreatedDate,
  MaterialId,
  CurrencyCode,
  SpendAmount
}
