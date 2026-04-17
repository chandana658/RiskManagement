
using { riskmanagement as rm } from '../db/schema';

@path: 'service/risk'
service RiskService {

  @odata.draft.enabled
  entity Risks as projection on rm.Risks {
    *,   // all fields

    case
      when prio_code = 'M' then 3   // Green
      when prio_code = 'L' then 2  // Red
      when prio_code = 'H' then 1   // Yellow
      else 0

  end as criticality : Integer
  };

  @odata.draft.enabled
  entity Mitigations as projection on rm.Mitigations;
}
annotate RiskService.Risks with @(UI: {

  HeaderInfo : {
    $Type         : 'UI.HeaderInfoType',
    TypeName      : 'Risk',
    TypeNamePlural: 'Risks',
    Title         : { Value: title }
  },

  LineItem : [
    {
      $Type: 'UI.DataField',
      Value: ID
    },
    {
      $Type: 'UI.DataField',
      Value: title
    },
    {
      $Type: 'UI.DataField',
      Value: owner
    },
    
    {
      $Type: 'UI.DataField',
      Value: prio_code,
      Criticality: criticality   
    },
    {
      $Type: 'UI.DataField',
      Value: impact
    }
  ],

 
  FieldGroup #AdminData : {
    $Type: 'UI.FieldGroupType',
    Label: 'Admin Information',
    Data : [
      { 
        $Type: 'UI.DataField',
         Value: createdAt 
         },
      { 
        $Type: 'UI.DataField', 
        Value: createdBy
         },
      { 
        $Type: 'UI.DataField', 
        Value: modifiedAt
         },
      { 
        $Type: 'UI.DataField', 
        Value: modifiedBy
         },
      { 
        $Type: 'UI.DataField', 
        Value: IsActiveEntity
         }
    ]
  },

  
  FieldGroup #BasicData : {
    $Type: 'UI.FieldGroupType',
    Label: 'Basic Information',
    Data : [
      { 
        $Type: 'UI.DataField', 
        Value: title,
         Label: 'Title'
          },
      { 
        $Type: 'UI.DataField',
         Value: descr,
          Label: 'Description'
           },
      { 
        $Type: 'UI.DataField',
         Value: owner, 
         Label: 'Owner'
          },
      {
        $Type: 'UI.DataField',
        Value: prio_code,
        Label: 'Priority',
        Criticality: criticality,
        
      },
      {
         $Type: 'UI.DataField', 
         Value: impact,
          Label: 'Impact' }
    ]
  },


  Facets : [
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Basic Information',
      Target: '@UI.FieldGroup#BasicData'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Admin Information',
      Target: '@UI.FieldGroup#AdminData'
    },
   
     {
      $Type : 'UI.ReferenceFacet',
      Label : 'Mitigations',
      Target: 'miti/@UI.FieldGroup#MitigationData'
    },
    
  ]
});
annotate  RiskService.Mitigations with @(UI:{
HeaderInfo  : {
    $Type : 'UI.HeaderInfoType',
    TypeName : 'Mitigation information',
    TypeNamePlural : 'Mitigation information',
},
 LineItem             : [
    {
      $Type: 'UI.DataField',
      Value: ID
    },
    {
      $Type: 'UI.DataField',
      Value: descr
    },
    {
      $Type: 'UI.DataField',
      Value: owner
    },
    {
      $Type      : 'UI.DataField',
      Value      : timeline
   
    },
 ],
      FieldGroup #MitigationData: {
    $Type: 'UI.FieldGroupType',
    Label: 'Mitigation Data',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: ID,
        Label:'ID'
      },
      {
        $Type: 'UI.DataField',
        Value: descr,
        Label:'descr'
      },
      {
        $Type: 'UI.DataField',
        Value: owner,
          Label:'owner'
      },
      {
        $Type: 'UI.DataField',
        Value: timeline,
          Label:'timeline'
      },
    ]
  },
  FieldGroup #AdminData: {
    $Type: 'UI.FieldGroupType',
    Label: 'Admin Data',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: createdBy
      },
      {
        $Type: 'UI.DataField',
        Value: createdAt
      },
      {
        $Type: 'UI.DataField',
        Value: modifiedBy
      },
      {
        $Type: 'UI.DataField',
        Value: modifiedAt
      },
      {
        $Type: 'UI.DataField',
        Value: imp
      }
    ]
  },
  Facets               : [
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Admin Data',
      Target: '@UI.FieldGroup#AdminData'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Mitigation Data',
      Target: '@UI.FieldGroup#MitigationData'
      
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : ' Risk Data',
      Target: 'risks/@UI.LineItem'
    },
 
  ]
 
});
 