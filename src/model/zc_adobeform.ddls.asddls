
@AccessControl.authorizationCheck: #CHECK

@EndUserText.label: 'Adobe Form Explorer'

@Metadata.allowExtensions: true

@Search.searchable: true

@VDM.viewType: #CONSUMPTION

define view entity ZC_AdobeForm
  as select from ZI_AdobeForm

{
      @Search.defaultSearchElement: true
  key FormName,

  key ObjectState,
  key Language,
  key TextID,

      @Search.defaultSearchElement: true
      FormText,

      FormType,
      FormUUID,
      SourceFormUUID,

      @Search.defaultSearchElement: true
      InterfaceName,

      DataProvider,
      FragmentType,

      @Search.defaultSearchElement: true
      PackageName,

      OriginalSystem,
      OriginalLanguage,
      Author,

      CreatedBy,
      CreationDate,
      CreationTime,

      LastChangedBy,
      LastChangeDate,
      LastChangeTime,

      /* Associations */
      _Interface,
      _Repository,
      _Layout
}
