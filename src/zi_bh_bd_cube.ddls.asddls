@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'composite cube for sales data'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #COMPOSITE
@Analytics.dataCategory: #CUBE
define view entity zi_bh_bd_cube as select from ZI_BH_BD_CO_S
association of many to one ZI_BH_BD_PROD as _Product
on $projection.ProductID = _Product.ProductId
{
  key ZI_BH_BD_CO_S.OrderId,
  ZI_BH_BD_CO_S.OrderNo,
  ZI_BH_BD_CO_S.Buyer,
  ZI_BH_BD_CO_S.ProductID,
  @DefaultAggregation: #SUM
  ZI_BH_BD_CO_S.Amount,
  ZI_BH_BD_CO_S.Currency,
  @DefaultAggregation: #SUM
  ZI_BH_BD_CO_S.Quantity,
  ZI_BH_BD_CO_S.Unit,
  /* Associations */
  ZI_BH_BD_CO_S._BusinessPartner.CompanyName as Customer,
  ZI_BH_BD_CO_S._BusinessPartner.Country as Country,
  _Product.Category as Category,
  _Product.Name as Product
    
}
