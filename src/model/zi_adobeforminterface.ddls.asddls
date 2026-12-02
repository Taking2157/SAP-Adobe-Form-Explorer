@AccessControl.authorizationCheck: #CHECK

@EndUserText.label: 'Adobe Form Interface'

@VDM.viewType: #BASIC

define view entity ZI_AdobeFormInterface
  as select from fpinterface as Interface

  association [0..*] to ZI_AdobeFormInterfaceText as _Text
    on  $projection.InterfaceName = _Text.InterfaceName
    and $projection.ObjectState   = _Text.ObjectState

{
  key Interface.name           as InterfaceName,
  key Interface.state          as ObjectState,

      Interface.interface_type as InterfaceType,

      @Semantics.user.createdBy: true
      Interface.firstuser      as CreatedBy,

      Interface.firstdate      as CreationDate,
      Interface.firsttime      as CreationTime,

      @Semantics.user.lastChangedBy: true
      Interface.lastuser       as LastChangedBy,

      Interface.lastdate       as LastChangeDate,
      Interface.lasttime       as LastChangeTime,

      case Interface.interface_type

      when ' '
      then 'ABAP Dictionary-Based Interface'

      when 'S'
      then 'Smart Forms-Compatible Interface'

      when 'X'
      then 'XML Schema-Based Interface'

      else 'Unknown'

      end                      as InterfaceTypeText,

      /* Associations */
      _Text
}
