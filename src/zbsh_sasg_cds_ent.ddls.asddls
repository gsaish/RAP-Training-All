@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS view entity'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBSH_SASG_CDS_ENT 
 with parameters
 p_ctry : abap.char(4)
as select from zbsh_sasg_bpa
{
    key bp_id as BpId,
    -- Data Expression Language
   case bp_role
   when '01' then 'Customer'
   when '02' then 'Supplier'
    end as BpRole,
   company_name as CompanyName,
   street as Street,
   country as Country,
   region as Region,
   city as City 
} where country = $parameters.p_ctry
