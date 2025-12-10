@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Basic Interface sales fact data'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #BASIC
@Analytics.dataCategory: #FACT
define view entity ZI_BH_BD_SALES as select from zbh_bd_sh
association of one to many zbh_bd_si as _Items on
$projection.OrderId = _Items.order_id
{
   key zbh_bd_sh.order_id as OrderId,
   zbh_bd_sh.order_no as OrderNo,
   zbh_bd_sh.buyer as Buyer,
   _Items.product as ProductID,
   @Semantics.amount.currencyCode: 'Currency'
   _Items.amount as Amount,
   _Items.currency as Currency,
   _Items.qty as Quantity,
   _Items.uom as Unit
}
