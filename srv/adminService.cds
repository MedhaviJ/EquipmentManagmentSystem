using {equipmentMgmtSystem.db as AdminModel} from  '../db/data-model.cds';

service AdminService{
    entity equipment as projection on AdminModel.equipment;
    entity equipmentIssue as projection on AdminModel.equipmentIssue;
    entity issueStatus as projection on AdminModel.issueStatus;
    entity equipmentStatus as projection on AdminModel.equipmentStatus;
    entity equipmentTypes as projection on AdminModel.equipmentTypes;
    entity equipmentTask as projection on AdminModel.equipmentTask;
    entity taskPriority as projection on AdminModel.taskPriority;
    entity taskStatus as projection on AdminModel.taskStatus;
    entity Employees as projection on AdminModel.Employees;    
    entity Locations as projection on AdminModel.Locations;
    entity Roles as projection on AdminModel.Roles;
    
}