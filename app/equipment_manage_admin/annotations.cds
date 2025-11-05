using AdminService as service from '../../srv/adminService';

//to change the column names- use label property in annotations or i18n file while creating entities
annotate service.equipment with @(
    UI.HeaderInfo: {
        TypeName: 'Equipment',
        TypeNamePlural: 'Equipments',
        Title: { Value: ID }
    },
    
    UI.LineItem: [
    {
        $Type: 'UI.DataField',
        Value: ID
    },
    {
        $Type: 'UI.DataField',
        Value: name
    },
    {
        $Type: 'UI.DataField',
        Value: type.name,
        Label: 'Equipment Type'
    },
    {
        $Type: 'UI.DataField',
        Value: manufacturer
    },
    {
        $Type: 'UI.DataField',
        Value: location.name
    },
    {
        $Type: 'UI.DataField',
        Value: status.name,
        Criticality : status.criticality,
        CriticalityRepresentation : #WithIcon,
    },
],
    UI.SelectionFields : [
        status_code,
    ],);

annotate service.equipment with {
    status @(
        Common.Label : '{i18n>Equipmentstatus}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'equipmentStatus',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : status_code,
                    ValueListProperty : 'code',
                },
            ],
            Label : 'Equipment Status',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.equipmentStatus with {
    code @Common.Text : name
};

