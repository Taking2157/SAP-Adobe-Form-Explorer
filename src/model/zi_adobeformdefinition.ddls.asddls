@EndUserText.label: 'Adobe Form Definition'
@AccessControl.authorizationCheck: #CHECK
@VDM.viewType: #BASIC

define view entity ZI_AdobeFormDefinition
  as select from fpcontext
{
  key name         as FormName,
  key state        as ObjectState,

      type         as FormType,
      cast( guid as abap.char(32) )        as FormUUID,
cast( source_guid as abap.char(32) ) as SourceFormUUID,
      interface    as InterfaceName,
      dataprovider as DataProvider,
      frtype       as FragmentType,

      @Semantics.user.createdBy: true
      firstuser    as CreatedBy,

      firstdate    as CreationDate,
      firsttime    as CreationTime,

      @Semantics.user.lastChangedBy: true
      lastuser     as LastChangedBy,

      lastdate     as LastChangeDate,
      lasttime     as LastChangeTime
}
where
  (
       name         like 'Z%'
    or name         like 'Y%'
  )
  and  dataprovider =    ''
