@EndUserText.label: 'Projection: PR UI'
define root view entity ZC_PR_HDR
  as projection on ZI_PR_HDR
{
  key PrUUID,
      CreatedBy,
      CreatedAt,
      CurrencyCode,
      TotalAmount,
      Status
}

define view entity ZC_PR_ITEM
  as projection on ZI_PR_ITEM
{
  key ItemUUID,
      PrUUID,
      MaterialId,
      Quantity,
      NetPrice,
      LineTotal
}