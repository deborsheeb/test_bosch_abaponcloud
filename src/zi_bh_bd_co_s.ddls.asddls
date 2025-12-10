@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Composite view'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #COMPOSITE
@Analytics.dataCategory: #FACT
define view entity ZI_BH_BD_CO_S as select from ZI_BH_BD_SALES
association of many to one ZI_BH_BD_BP as _BusinessPartner
on $projection.Buyer = _BusinessPartner.BpId
{
    key ZI_BH_BD_SALES.OrderId,
    ZI_BH_BD_SALES.OrderNo,
    ZI_BH_BD_SALES.Buyer,
    ZI_BH_BD_SALES.ProductID,
    ZI_BH_BD_SALES.Amount,
    ZI_BH_BD_SALES.Currency,
    ZI_BH_BD_SALES.Quantity,
    ZI_BH_BD_SALES.Unit,
    _BusinessPartner
}
