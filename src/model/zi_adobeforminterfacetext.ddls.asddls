@EndUserText.label: 'Adobe Form Interface Text'
@AccessControl.authorizationCheck: #CHECK
@VDM.viewType: #BASIC

define view entity ZI_AdobeFormInterfaceText
  as select from fpinterfacet
{
  key name     as InterfaceName,
  key state    as ObjectState,

      @Semantics.language: true
  key language as Language,

  key cast( id as abap.char(32) ) as TextID,

      @Semantics.text: true
      text     as InterfaceText
}
