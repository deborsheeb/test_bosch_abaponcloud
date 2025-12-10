@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Understanding joins'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBH_BD_JOIN as select from ZBH_BD_VOV as bp
inner join zbh_bd_sh as sales
on bp.BpId = sales.buyer
{
  key bp.BpId,
  key sales.order_id as OrderNo,
  bp.BpRole,
  bp.CompanyName,
  bp.Country,
  bp.City, 
  sales.gross_amount as GrossAmount,
  sales.currency_code as CurrencyCode
}
