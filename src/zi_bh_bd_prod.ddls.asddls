@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Dimension, Product, Basic Interface'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #BASIC
@Analytics.dataCategory: #DIMENSION 
define view entity ZI_BH_BD_PROD as select from zbh_bd_pct
{
 key product_id as ProductId,
 name as Name,
 category as Category,
 price as Price,
 currency as Currency,
 discount as Discount
}
