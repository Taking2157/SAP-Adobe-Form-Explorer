@AccessControl.authorizationCheck: #CHECK

@EndUserText.label: 'Adobe Form Interface'

@VDM.viewType: #BASIC

define view entity ZI_AdobeFormInterface
  as select from fpinterface as Interface

  association [0..*] to ZI_AdobeFormInterfaceText as _Text
    on  $projection.InterfaceName = _Text.InterfaceName
    and $projection.ObjectState   = _Text.ObjectState

  association [0..1] to ZI_AdobeFormRepository    as _Repository
    on  $projection.InterfaceName = _Repository.ObjectName
    and _Repository.ProgramID     = 'R3TR'
    and _Repository.ObjectType    = 'SFPI'

{
  key Interface.name                as InterfaceName,
  key Interface.state               as ObjectState,

      Interface.interface_type      as InterfaceType,

      @Semantics.user.createdBy: true
      Interface.firstuser           as CreatedBy,

      Interface.firstdate           as CreationDate,
      Interface.firsttime           as CreationTime,

      @Semantics.user.lastChangedBy: true
      Interface.lastuser            as LastChangedBy,

      Interface.lastdate            as LastChangeDate,
      Interface.lasttime            as LastChangeTime,

      /* Repository Information */
      _Repository.PackageName,
      _Repository.OriginalSystem,
      _Repository.OriginalLanguage,
      _Repository.Author,

      /* Associations */
      _Text,
      _Repository
}
