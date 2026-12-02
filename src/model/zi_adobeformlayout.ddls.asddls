
@AccessControl.authorizationCheck: #CHECK

@EndUserText.label: 'Adobe Form Layout Information'

@VDM.viewType: #BASIC

define view entity ZI_AdobeFormLayout
  as select from fplayout as Layout

{
  key Layout.name      as FormName,
  key Layout.state     as ObjectState,

      Layout.formtech  as LayoutTechnology,
      Layout.type      as LayoutType,

      @Semantics.user.createdBy: true
      Layout.firstuser as CreatedBy,

      Layout.firstdate as CreationDate,
      Layout.firsttime as CreationTime,

      @Semantics.user.lastChangedBy: true
      Layout.lastuser  as LastChangedBy,

      Layout.lastdate  as LastChangeDate,
      Layout.lasttime  as LastChangeTime
}

where Layout.name like 'Z%'
   or Layout.name like 'Y%'
