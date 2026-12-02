@AccessControl.authorizationCheck: #CHECK

@EndUserText.label: 'Adobe Form Repository Information'

@VDM.viewType: #BASIC

define view entity ZI_AdobeFormRepository
  as select from tadir

{
  key pgmid      as ProgramID,
  key object     as ObjectType,
  key obj_name   as ObjectName,

      devclass   as PackageName,
      srcsystem  as OriginalSystem,

      @Semantics.language: true
      masterlang as OriginalLanguage,

      author     as Author
}

where pgmid = 'R3TR'
  and (   object = 'SFPF'
       or object = 'SFPI')
