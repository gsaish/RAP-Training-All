@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking supplement processor projection layer'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define view entity ZBSH_SAS_BOOKSUPPL_PROCESSOR as projection on ZBSH_sasg_BOOKSUPPL
{
    key TravelId,
    key BookingId,
    key BookingSupplementId,
    SupplementId,
    Price,
    CurrencyCode,
    LastChangedAt,
    /* Associations */
    _Booking : redirected to parent ZBSH_SAS_BOOKING_PROCESSOR,
    _Product,
    _SupplementText,
    _Travel : redirected to ZBSH_SAS_TRAVEL_PROCESSOR
}
