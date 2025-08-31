@EndUserText.label: 'PR Item (Child)'
define view entity ZI_PR_ITEM
  as select from zt_pr_item
{
  key uuid       as ItemUUID,
  parent_uuid    as PrUUID,
  material_id    as MaterialId,
  quantity       as Quantity,
  net_price      as NetPrice,
  line_total     as LineTotal
}
association to parent ZI_PR_HDR as _Header on _Header.PrUUID = ZI_PR_ITEM.PrUUID;