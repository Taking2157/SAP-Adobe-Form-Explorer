@EndUserText.label: 'Adobe Form Text'
@AccessControl.authorizationCheck: #CHECK
@VDM.viewType: #BASIC

define view entity ZI_AdobeFormText
  as select from fpcontextt
{
  key name     as FormName,
  key state    as ObjectState,

      @Semantics.language: true
  key language as Language,

  key id       as TextID,

      @Semantics.text: true
      text     as FormText
}
where
     name like 'Z%'
  or name like 'Y%'
