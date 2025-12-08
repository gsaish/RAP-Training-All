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
define view entity ZI_BSH_SASG_CO_S as select from ZI_BSH_SASG_SALES
association of many to one ZI_BSH_SASG_BPA as _BusinessPartner
on $projection.Buyer = _BusinessPartner.BpId
{
    key ZI_BSH_SASG_SALES.OrderId,
   ZI_BSH_SASG_SALES.OrderNo,
   ZI_BSH_SASG_SALES.Buyer,
   ZI_BSH_SASG_SALES.ProductId,
   ZI_BSH_SASG_SALES.Amount,
   ZI_BSH_SASG_SALES.Currency,
   ZI_BSH_SASG_SALES.Quantity,
   ZI_BSH_SASG_SALES.Unit,
   _BusinessPartner
}
