namespace equipmentMgmtSystem.db;

using {
    cuid,
    managed
} from '@sap/cds/common';

entity equipment : cuid, managed {
    name         : String @title: '{i18n>name}';
    type         : Association to equipmentTypes;
    location     : Association to Locations;
    manufacturer : String @title: '{i18n>manufact}';
    status       : Association to equipmentStatus;
    tasks        : Composition of many equipmentTask
                       on tasks.equipment = $self; // one equipment can have multiple task
    issues       : Association to many equipmentIssue
                       on issues.equipment = $self;
}

entity equipmentTask : cuid, managed {
    description : String(255);
    dueDate     : Date;
    equipment   : Association to equipment; //managed association,i,e cap will create equipment_ID which will match with equipment table
    priority    : Association to taskPriority;
    status      : Association to taskStatus;
    assignTo    : Association to Employees;
}

entity Employees : cuid, managed {
    name     : String(100);
    username : String(100);
    email    : String(50);
    role     : Association to Roles;
}

entity Roles {
    key code : String(5);
        type : String(30);
}

entity Locations {
    key code : String(10);
        name : String(50) @title: '{i18n>location}';
}

entity equipmentTypes {
    key code : String(10);
        name : String(100) @title: '{i18n>equipType}';
}

entity equipmentIssue : cuid, managed {
    description : String(255);
    equipment   : Association to equipment;
    status      : Association to issueStatus;
    reportedBy  : Association to Employees;

}

entity issueStatus {
    key code : String(10);
        name : String(50);
}

entity equipmentStatus {
    key code : String(10);
        name : String(50) @title: '{i18n>equipStatus}';
        criticality: Integer;
}

entity taskPriority {
    key code : String(10);
        name : String(50);
}

entity taskStatus {
    key code : String(10);
        name : String(50);
}
