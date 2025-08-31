
@EndUserText.label: 'PR Spend Cube (Analytics)'
@Analytics.dataCategory: #CUBE
define view entity ZI_PR_SPEND_CUBE
  as select from ZI_PR_ITEM as Item
    inner join ZI_PR_HDR as Header on Item.PrUUID = Header.PrUUID
{
  key Header.CreatedBy              as CreatedBy,
      cast( Header.CreatedAt as abap.dats ) as CreatedDate,
  key Item.MaterialId               as MaterialId,
      Header.CurrencyCode,
      @DefaultAggregation: #SUM
      Item.LineTotal                as SpendAmount
}
