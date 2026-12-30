codeunit 50054 "Asset Return Management"
{
    procedure ReturnAsset(AssetNo: Code[20]; Condition: Enum "Asset Condition"; Remarks: Text[250])
    var
        Asset: Record "Fixed Asset";
        AssetAssignment: Record "Asset Assignment";
        AssetReturn: Record "Asset Return";
        AssetEvents: Codeunit "Asset Events";
        IsHandled: Boolean;

    begin
        AssetEvents.OnBeforeReturnAsset(AssetNo, Condition, IsHandled);
        if IsHandled then
            exit;

        Asset.Get(AssetNo);
        if (Condition = Condition::Lost) and (Remarks = '') then
            Error('Enter a remark explaining how asset %1 was lost.', AssetNo);

        if not (Asset."Asset Status" in [Asset."Asset Status"::Assigned, Asset."Asset Status"::Misplaced, Asset."Asset Status"::Broken]) then
            Error('Asset %1 is not currently Assigned and cannot be returned.', AssetNo);

        AssetAssignment.SetRange("Asset No.", AssetNo);
        AssetAssignment.SetRange(Active, true);
        if not AssetAssignment.FindLast() then
            Error('No active assignment was found for asset %1.', AssetNo);

        AssetReturn.Init();
        AssetReturn."Asset No." := AssetNo;
        AssetReturn."Employee No." := AssetAssignment."Employee No.";
        AssetReturn.Condition := Condition;
        AssetReturn.Remarks := Remarks;
        AssetReturn.Insert(true);

        AssetAssignment.Active := false;
        AssetAssignment.Modify(true);

        Asset."Asset Condition" := Condition;
        Clear(Asset."Responsible Employee");

        case Condition of
            Condition::New, Condition::Good, Condition::Fair:
                Asset."Asset Status" := Asset."Asset Status"::Available;
            Condition::Damaged, Condition::"Under Repair", Condition::"Beyond Repair":
                Asset."Asset Status" := Asset."Asset Status"::"Under Maintenance";
            Condition::Lost:
                begin
                    Asset."Asset Status" := Asset."Asset Status"::Lost;
                    Asset.Blocked := true;
                end;
        end;

        Asset.Modify(true);
        AssetEvents.OnAfterReturnAsset(AssetReturn, Asset);
        NotifyRequesterOfReturn(AssetAssignment, AssetNo, Condition);
        WarnMissingAccessories(AssetAssignment."No.");
    end;

    local procedure WarnMissingAccessories(AssignmentNo: Code[20])
    var
        Accessory: Record "Asset Assignment Accessory";
    begin
        if not GuiAllowed() then
            exit;
        Accessory.SetRange("Assignment No.", AssignmentNo);
        Accessory.SetRange(Returned, false);
        Accessory.SetRange(Waived, false);
        if not Accessory.IsEmpty() then
            Message('%1 accessory line(s) are still outstanding. See Missing Accessories.', Accessory.Count());
    end;

    local procedure NotifyRequesterOfReturn(AssetAssignment: Record "Asset Assignment"; AssetNo: Code[20]; Condition: Enum "Asset Condition")
    var
        AssetRequestHeader: Record "Asset Request Header";
        AssetNotificationManagement: Codeunit "Asset Notification Management";
        NotificationText: Text;
    begin
        if AssetAssignment."Document No." = '' then
            exit;

        if not AssetRequestHeader.Get(AssetAssignment."Document No.") then
            exit;

        if Condition = Condition::Lost then
            NotificationText := StrSubstNo('Asset %1 has been reported lost.', AssetNo)
        else
            NotificationText := StrSubstNo('Asset %1 has been returned (condition: %2).', AssetNo, Condition);

        AssetNotificationManagement.Notify(
            AssetRequestHeader."Requested By",
            NotificationText,
            AssetRequestHeader."No.");
    end;

    procedure SetExceptionStatus(AssetNo: Code[20]; NewStatus: Enum "Asset Status")
    var
        Asset: Record "Fixed Asset";
    begin
        Asset.Get(AssetNo);
        if not (Asset."Asset Status" in [Asset."Asset Status"::Available, Asset."Asset Status"::Assigned]) then
            Error('Asset %1 must be Available or Assigned to be marked %2.', AssetNo, NewStatus);
        Asset."Asset Status" := NewStatus;
        Asset.Modify(true);
    end;

    procedure ClearExceptionStatus(AssetNo: Code[20])
    var
        Asset: Record "Fixed Asset";
        AssetAssignment: Record "Asset Assignment";
    begin
        Asset.Get(AssetNo);
        if not (Asset."Asset Status" in [Asset."Asset Status"::Misplaced, Asset."Asset Status"::Broken]) then
            Error('Asset %1 is not marked Misplaced or Broken.', AssetNo);
        AssetAssignment.SetRange("Asset No.", AssetNo);
        AssetAssignment.SetRange(Active, true);
        if AssetAssignment.IsEmpty() then
            Asset."Asset Status" := Asset."Asset Status"::Available
        else
            Asset."Asset Status" := Asset."Asset Status"::Assigned;
        Asset.Modify(true);
    end;
}