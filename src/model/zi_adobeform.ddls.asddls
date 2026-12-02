@AccessControl.authorizationCheck: #CHECK

@EndUserText.label: 'Adobe Form Information'

@VDM.viewType: #COMPOSITE

define view entity ZI_AdobeForm
  as select from ZI_AdobeFormText       as Text

    inner join   ZI_AdobeFormDefinition as Definition
      on  Text.FormName    = Definition.FormName
      and Text.ObjectState = Definition.ObjectState

  association [0..1] to ZI_AdobeFormInterface  as _Interface
    on  $projection.InterfaceName = _Interface.InterfaceName
    and $projection.ObjectState   = _Interface.ObjectState

  association [0..1] to ZI_AdobeFormRepository as _Repository
    on  $projection.FormName   = _Repository.ObjectName
    and _Repository.ProgramID  = 'R3TR'
    and _Repository.ObjectType = 'SFPF'

  association [0..1] to ZI_AdobeFormLayout     as _Layout
    on  $projection.FormName    = _Layout.FormName
    and $projection.ObjectState = _Layout.ObjectState

{
      /* Key Fields */
  key Text.FormName,

      Text.ObjectState,
      Text.Language,
      Text.TextID,

      /* Form Information */
      Text.FormText,
      Definition.FormType,
      Definition.FormUUID,
      Definition.SourceFormUUID,
      Definition.InterfaceName,
      Definition.DataProvider,
      Definition.FragmentType,

      /* Administrative Information */
      Definition.CreatedBy,
      Definition.CreationDate,
      Definition.CreationTime,
      Definition.LastChangedBy,
      Definition.LastChangeDate,
      Definition.LastChangeTime,

      /* Repository Information */
      _Repository.PackageName,
      _Repository.OriginalSystem,
      _Repository.OriginalLanguage,
      _Repository.Author,

      /* Associations */
      _Interface,
      _Repository,
      _Layout
}

where Text.ObjectState = 'A'
  and Text.Language    = $session.system_language
  and Text.TextID      = ' '
