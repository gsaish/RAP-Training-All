@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Association'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBSH_SASG_ASSOCIATION as select from ZBSH_SAS_VOV as bpa
association of one to many zbsh_sasg_so_hdr as _Sales
on $projection.BpKey = _Sales.buyer
{
    key bpa.BpId as BpKey,
   bpa.BpRole,
   bpa.CompanyName,
   bpa.Country,
   bpa.City,   
   --exposed association - join will be applied @ runtime
   _Sales
   --adhoc association
   --_Sales.order_no   
}
