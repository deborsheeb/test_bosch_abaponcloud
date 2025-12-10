@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Supplement'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCAT_BD_BOOKSUPPL as select from /dmo/booksuppl_m
association to parent ZCAT_BD_BOOKING as _Booking
  on $projection.BookingId = _Booking.BookingId and
     $projection.TravelId = _Booking.TravelId
association[1..1] to ZCAT_BD_TRAVEL as _Travel
  on $projection.TravelId = _Travel.TravelId
association[1..1] to /DMO/I_Supplement as _Product
  on $projection.BookingSupplementId = _Product.SupplementID
association[1..1] to /DMO/I_SupplementText as _SupplementText
  on $projection.SupplementId = _SupplementText.SupplementID    
       
{
    key travel_id as TravelId,
    key booking_id as BookingId,
    key booking_supplement_id as BookingSupplementId,
    supplement_id as SupplementId,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    price as Price,
    currency_code as CurrencyCode,
    last_changed_at as LastChangedAt,
    _Booking,
    _Travel,
    _Product,
    _SupplementText
}
