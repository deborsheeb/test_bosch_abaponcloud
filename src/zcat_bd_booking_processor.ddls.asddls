@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking processor CDS entity'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define view entity ZCAT_BD_BOOKING_PROCESSOR as projection on ZCAT_BD_BOOKING
{
    key TravelId,
    key BookingId,
    BookingDate,
    CustomerId,
    CarrierId,
    ConnectionId,
    FlightDate,
    FlightPrice,
    CurrencyCode,
    BookingStatus,
    LastChangedAt,
    /* Associations */
    _BookingStatus,
    _BookingSupplement : redirected to composition child ZCAT_BD_BOOKSUPPL_PROCESSOR,
    _Carrier,
    _Connections,
    _Customer,
    _Travel : redirected to parent ZCAT_BD_TRAVEL_PROCESSOR
}
