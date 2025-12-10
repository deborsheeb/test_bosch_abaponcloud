@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'sales consumption for analytic use case'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #CONSUMPTION
@Analytics.query: true
define view entity ZC_BH_BD_ANA as select from zi_bh_bd_cube 
{
   @AnalyticsDetails.query.axis: #ROWS
   key Customer,
   key Country,
   key Category,
   key Product,
   Amount,
   @AnalyticsDetails.query.axis: #COLUMNS
   @Consumption.filter.defaultValue: 'EA'   
   @Consumption.filter.selectionType: #SINGLE
   Currency,
   Quantity,
   @AnalyticsDetails.query.axis: #COLUMNS
   @Consumption.filter.defaultValue: 'EA'
   @Consumption.filter.selectionType: #SINGLE   
   Unit
}
