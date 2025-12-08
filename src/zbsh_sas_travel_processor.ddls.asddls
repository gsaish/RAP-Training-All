@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel projection'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define root view entity ZBSH_SAS_TRAVEL_PROCESSOR as projection on ZBSH_SASG_tRAVEL
{
    key TravelId,
    AgencyId,
    CustomerId,
    BeginDate,
    EndDate,
    BookingFee,
    TotalPrice,
    CurrencyCode,
    Description,
    OverallStatus,
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
    AgencyName,
    CustomerName,
    StatusDescription,
    IconColor,
    /* Associations */
    _Agency,
    _Booking :  redirected to composition child ZBSH_SAS_BOOKING_PROCESSOR,
    _Currency,
    _Customer,
    _Status,
   @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_BSH_SASG_VE_CALC'
   @EndUserText.label: 'CO2 Tax'
   virtual CO2Tax : abap.int4,
   @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_BSH_SASG_VE_CALC'
   @EndUserText.label: 'Week Day'
   virtual dayOfTheFlight : abap.char( 9 )
}
