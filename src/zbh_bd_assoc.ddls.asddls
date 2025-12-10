@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Understanding joins'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBH_BD_ASSOC as select from ZBH_BD_VOV as bp
association of one to many zbh_bd_sh as _sales
on $projection.Bpkey = _sales.buyer
{
  key bp.BpId as Bpkey,
  bp.BpRole,
  bp.CompanyName,
  bp.Country,
  bp.City,
  -- Exposed association - join will be executed on run time 
  _sales
}
