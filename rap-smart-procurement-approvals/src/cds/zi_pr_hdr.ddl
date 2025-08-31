@EndUserText.label: 'PR Header (Root)'
define root view entity ZI_PR_HDR
  as select from zt_pr_hdr
{
  key uuid       as PrUUID,
      @Semantics.user.createdBy: true
      created_by as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at as CreatedAt,
      currency   as CurrencyCode,
      total_amt  as TotalAmount,
      status     as Status
}