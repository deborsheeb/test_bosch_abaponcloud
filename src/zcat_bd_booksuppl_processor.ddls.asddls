@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Supplement Processor'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define view entity ZCAT_BD_BOOKSUPPL_PROCESSOR as projection on ZCAT_BD_BOOKSUPPL
{
    key TravelId,
    key BookingId,
    key BookingSupplementId,
    SupplementId,
    Price,
    CurrencyCode,
    LastChangedAt,
    /* Associations */
    _Booking : redirected to parent ZCAT_BD_BOOKING_PROCESSOR,
    _Product,
    _SupplementText,
    _Travel : redirected to ZCAT_BD_TRAVEL_PROCESSOR
}
