-- This is the name of the HANA view and DDIC view which will et created 
@AbapCatalog.sqlViewName: 'ZBHBDCDSVIEW'
-- Tell HANA engine to inject all where conditions in the database
@AbapCatalog.compiler.compareFilter: true
-- if we do not mark the key fields in view, it will consider table keys as key for the view
@AbapCatalog.preserveKey: true
-- Authorization: Securing our data
@AccessControl.authorizationCheck: #NOT_REQUIRED
-- Description of the View
@EndUserText.label: 'CDS view basics'
@Metadata.ignorePropagatedAnnotations: true
define view ZBH_BD_CDS_VIEW as select from zbh_bd_bp
{
    key bp_id as BpId,
    bp_role as BpRole,
    company_name as CompanyName,
    street as Street,
    country as Country,
    region as Region,
    city as City
}
