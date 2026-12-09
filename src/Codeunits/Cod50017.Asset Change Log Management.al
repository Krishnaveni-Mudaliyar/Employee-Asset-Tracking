codeunit 50017 "Asset Change Log Management"
{
    procedure EnableChangeLog()
    var
        ChangeLogSetup: Record "Change Log Setup";
    begin
        if not ChangeLogSetup.Get() then begin
            ChangeLogSetup.Init();
            ChangeLogSetup.Insert();
        end;
        if not ChangeLogSetup."Change Log Activated" then begin
            ChangeLogSetup."Change Log Activated" := true;
            ChangeLogSetup.Modify();
        end;

        EnableTable(Database::"Asset Request Header");
        EnableTable(Database::"Asset Request Line");
        EnableTable(Database::"Asset Assignment");
        EnableTable(Database::"Asset Assignment Accessory");
        EnableTable(Database::"Asset Return");
        EnableTable(Database::"Asset Transfer");
        EnableTable(Database::"Asset Maintenance");
        EnableTable(Database::"Asset Disposal");
        EnableTable(Database::"Asset Stocktake Header");
        EnableTable(Database::"Asset Clearance Header");
        EnableTable(Database::"Asset Clearance Line");
        EnableTable(Database::"Asset Category");
        EnableTable(Database::"Asset Sub Category");
        EnableTable(Database::"Asset Brand");
        EnableTable(Database::"Asset Setup");
        EnableFixedAssetFields();
    end;

    local procedure EnableTable(TableNo: Integer)
    var
        ChangeLogSetupTable: Record "Change Log Setup (Table)";
    begin
        if not ChangeLogSetupTable.Get(TableNo) then begin
            ChangeLogSetupTable.Init();
            ChangeLogSetupTable."Table No." := TableNo;
            ChangeLogSetupTable.Insert();
        end;

        ChangeLogSetupTable."Log Insertion" := ChangeLogSetupTable."Log Insertion"::"All Fields";
        ChangeLogSetupTable."Log Modification" := ChangeLogSetupTable."Log Modification"::"All Fields";
        ChangeLogSetupTable."Log Deletion" := ChangeLogSetupTable."Log Deletion"::"All Fields";
        ChangeLogSetupTable.Modify();
    end;

    local procedure EnableFixedAssetFields()
    var
        ChangeLogSetupTable: Record "Change Log Setup (Table)";
    begin
        if not ChangeLogSetupTable.Get(Database::"Fixed Asset") then begin
            ChangeLogSetupTable.Init();
            ChangeLogSetupTable."Table No." := Database::"Fixed Asset";
            ChangeLogSetupTable.Insert();
        end;

        ChangeLogSetupTable."Log Insertion" := ChangeLogSetupTable."Log Insertion"::"Some Fields";
        ChangeLogSetupTable."Log Modification" := ChangeLogSetupTable."Log Modification"::"Some Fields";
        ChangeLogSetupTable."Log Deletion" := ChangeLogSetupTable."Log Deletion"::"Some Fields";
        ChangeLogSetupTable.Modify();

        EnableField(Database::"Fixed Asset", 'Asset Status');
        EnableField(Database::"Fixed Asset", 'Asset Condition');
        EnableField(Database::"Fixed Asset", 'Responsible Employee');
        EnableField(Database::"Fixed Asset", 'Blocked');
        EnableField(Database::"Fixed Asset", 'FA Location Code');
    end;

    local procedure EnableField(TargetTableNo: Integer; TargetFieldName: Text)
    var
        TableField: Record Field;
        ChangeLogSetupField: Record "Change Log Setup (Field)";
    begin
        TableField.SetRange(TableNo, TargetTableNo);
        TableField.SetRange(FieldName, TargetFieldName);
        if not TableField.FindFirst() then
            exit;

        if not ChangeLogSetupField.Get(TargetTableNo, TableField."No.") then begin
            ChangeLogSetupField.Init();
            ChangeLogSetupField."Table No." := TargetTableNo;
            ChangeLogSetupField."Field No." := TableField."No.";
            ChangeLogSetupField.Insert();
        end;

        ChangeLogSetupField."Log Insertion" := true;
        ChangeLogSetupField."Log Modification" := true;
        ChangeLogSetupField."Log Deletion" := true;
        ChangeLogSetupField.Modify();
    end;
}