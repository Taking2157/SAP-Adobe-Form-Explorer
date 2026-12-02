@EndUserText.label: 'Adobe Form Information'
@AccessControl.authorizationCheck: #CHECK
@VDM.viewType: #COMPOSITE

define view entity ZI_AdobeForm
  as select from ZI_AdobeFormText       as Text

    inner join   ZI_AdobeFormDefinition as Definition on  Text.FormName    = Definition.FormName
                                                      and Text.ObjectState = Definition.ObjectState

{
  key Text.FormName,
  key Text.ObjectState,
  key Text.Language,
  key Text.TextID,

      Text.FormText,

      Definition.FormType,
      Definition.FormUUID,
      Definition.SourceFormUUID,
      Definition.InterfaceName,
      Definition.DataProvider,
      Definition.FragmentType,
      Definition.CreatedBy,
      Definition.CreationDate,
      Definition.CreationTime,
      Definition.LastChangedBy,
      Definition.LastChangeDate,
      Definition.LastChangeTime
}
where
      Text.ObjectState = 'A'
  and Text.Language    = $session.system_language
