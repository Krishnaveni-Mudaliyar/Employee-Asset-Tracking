codeunit 50002 "Asset Assignment Management"
{
    procedure AssignAsset(var AssetRequestLine: Record "Asset Request Line"; AssetNo: Code[20])
    var
        AssetRequestHeader: Record "Asset Request Header";
        Asset: Record "Fixed Asset";
        AssetAssignment: Record "Asset Assignment";
        AssetEvents: Codeunit "Asset Events";
        IsHandled: Boolean;

    begin
        AssetEvents.OnBeforeAssignAsset(AssetRequestLine, AssetNo, IsHandled);
        if IsHandled then
            exit;

        AssetRequestHeader.Get(AssetRequestLine."Document No.");
        if AssetRequestHeader.Status <> AssetRequestHeader.Status::Approved then
            Error('Asset request %1 must be Approved before assets can be assigned.',
                AssetRequestHeader."No.");

        if AssetRequestLine."Assigned Quantity" >= AssetRequestLine."Approved Quantity" then
            Error('Asset request line for %1 is already fully assigned (%2 of %3).',
                AssetRequestLine."Asset Category Code",
                AssetRequestLine."Assigned Quantity",
                AssetRequestLine."Approved Quantity");

        Asset.Get(AssetNo);

        if Asset.Blocked then
            Error('Asset %1 is blocked and cannot be assigned.', AssetNo);

        if Asset.Inactive then
            Error('Asset %1 is inactive in Fixed Assets and cannot be assigned.', AssetNo);

        case Asset."Asset Status" of
            Asset."Asset Status"::Assigned:
                Error('Asset %1 is already assigned to another employee.', AssetNo);
            Asset."Asset Status"::"Under Maintenance":
                Error('Asset %1 is under maintenance and cannot be assigned.', AssetNo);
            Asset."Asset Status"::Disposed:
                Error('Asset %1 has been disposed and cannot be assigned.', AssetNo);
        end;

        if Asset."Asset Status" <> Asset."Asset Status"::Available then
            Error('Asset %1 is not Available (current status: %2).', AssetNo, Asset."Asset Status");

        if (AssetRequestLine."Asset Category Code" <> '') and
     (Asset."Asset Category Code" <> AssetRequestLine."Asset Category Code")
  then
            Error('Asset %1 does not belong to the requested category %2.',
                AssetNo,
                AssetRequestLine."Asset Category Code");

        if (AssetRequestLine."Asset Sub Category Code" <> '') and
           (Asset."Asset Sub Category Code" <> AssetRequestLine."Asset Sub Category Code")
        then
            Error('Asset %1 does not belong to the requested sub category %2.',
                AssetNo,
                AssetRequestLine."Asset Sub Category Code");

        AssetAssignment.Init();
        AssetAssignment."Document No." := AssetRequestLine."Document No.";
        AssetAssignment."Document Line No." := AssetRequestLine."Line No.";
        AssetAssignment."Asset No." := AssetNo;
        AssetAssignment."Employee No." := AssetRequestHeader."Employee No.";
        AssetAssignment."Expected Return Date" := AssetRequestLine."Expected Return Date";
        AssetAssignment.Insert(true);

        Asset."Asset Status" := Asset."Asset Status"::Assigned;
        Asset."Responsible Employee" := AssetRequestHeader."Employee No.";
        Asset.Modify(true);
        AssetEvents.OnAfterAssignAsset(AssetAssignment, Asset);

        AssetRequestLine.Validate(
            "Assigned Quantity",
            AssetRequestLine."Assigned Quantity" + 1);
        AssetRequestLine.Modify(true);

        NotifyRequesterOfAssignment(AssetRequestHeader, AssetNo);
        CloseHeaderIfFullyAssigned(AssetRequestHeader);
    end;

    procedure BulkAssignFromStock(var AssetRequestLine: Record "Asset Request Line"; ExpectedReturnDate: Date): Integer
    var
        Asset: Record "Fixed Asset";
        RemainingToAssign: Integer;
        AssignedCount: Integer;
    begin
        RemainingToAssign := AssetRequestLine."Approved Quantity" - AssetRequestLine."Assigned Quantity";

        if RemainingToAssign <= 0 then
            Error('Asset request line for %1 is already fully assigned (%2 of %3).',
                AssetRequestLine."Asset Category Code",
                AssetRequestLine."Assigned Quantity",
                AssetRequestLine."Approved Quantity");

        Asset.SetRange("Asset Status", Asset."Asset Status"::Available);
        Asset.SetRange("Blocked", false);
        if AssetRequestLine."Asset Category Code" <> ''
        then
            Asset.SetRange("Asset Category Code", AssetRequestLine."Asset Category Code");
        if AssetRequestLine."Asset Sub Category Code" <> '' then
            Asset.SetRange("Asset Sub Category Code", AssetRequestLine."Asset Sub Category Code");
        if not Asset.FindSet() then
            exit(0);

        AssignedCount := 0;

        repeat
            if AssignedCount < RemainingToAssign then begin
                AssignAsset(AssetRequestLine, Asset."No.");
                AssignedCount += 1;
            end;
        until (Asset.Next() = 0) or (AssignedCount >= RemainingToAssign);

        exit(AssignedCount);
    end;

    procedure AcknowledgeHandover(var AssetAssignment: Record "Asset Assignment")
    begin
        AssetAssignment.TestField(Active, true);

        if AssetAssignment.Acknowledged then
            Error('Assignment %1 has already been acknowledged on %2.', AssetAssignment."No.", AssetAssignment."Acknowledged Date");

        AssetAssignment.Acknowledged := true;
        AssetAssignment."Acknowledged Date" := Today();
        AssetAssignment."Acknowledged By" := CopyStr(UserId(), 1, MaxStrLen(AssetAssignment."Acknowledged By"));
        AssetAssignment.Modify(true);
    end;

    procedure CountUnacknowledged(EmployeeNo: Code[20]): Integer
    var
        AssetAssignment: Record "Asset Assignment";
    begin
        AssetAssignment.SetRange("Employee No.", EmployeeNo);
        AssetAssignment.SetRange(Active, true);
        AssetAssignment.SetRange(Acknowledged, false);
        exit(AssetAssignment.Count());
    end;

    local procedure NotifyRequesterOfAssignment(AssetRequestHeader: Record "Asset Request Header"; AssetNo: Code[20])
    var
        AssetNotificationManagement: Codeunit "Asset Notification Management";
    begin
        AssetNotificationManagement.Notify(
            AssetRequestHeader."Requested By",
            StrSubstNo('Asset %1 has been assigned to you for request %2.',
                AssetNo,
                AssetRequestHeader."No."),
            AssetRequestHeader."No.");
    end;

    procedure ExtendReturnDate(var AssetAssignment: Record "Asset Assignment"; NewReturnDate: Date; Reason: Text[250])
    begin
        AssetAssignment.TestField(Active, true);

        if Reason = '' then
            Error('Enter a reason for extending the return date.');

        if NewReturnDate <= Today() then
            Error('The new return date must be after today.');

        if (AssetAssignment."Expected Return Date" <> 0D) and (NewReturnDate <= AssetAssignment."Expected Return Date") then
            Error('The new return date must be later than the current one (%1).', AssetAssignment."Expected Return Date");

        if AssetAssignment."Original Return Date" = 0D then
            AssetAssignment."Original Return Date" := AssetAssignment."Expected Return Date";

        AssetAssignment."Expected Return Date" := NewReturnDate;
        AssetAssignment."Extension Count" += 1;
        AssetAssignment."Last Extension Reason" := Reason;
        AssetAssignment.Modify(true);
    end;

    procedure ReplaceAsset(var OldAssignment: Record "Asset Assignment"; NewAssetNo: Code[20]; ReturnCondition: Enum "Asset Condition"; Reason: Text[250])
    var
        NewAssignment: Record "Asset Assignment";
        NewAsset: Record "Fixed Asset";
        AssetReturnManagement: Codeunit "Asset Return Management";
        OldAssignmentNo: Code[20];
        EmployeeNo: Code[20];
    begin
        OldAssignment.TestField(Active, true);

        if Reason = '' then
            Error('Enter a reason for replacing the asset.');

        if NewAssetNo = OldAssignment."Asset No." then
            Error('Choose a different asset. The replacement cannot be the asset being replaced.');

        CheckAssetIsAvailable(NewAssetNo);

        OldAssignmentNo := OldAssignment."No.";
        EmployeeNo := OldAssignment."Employee No.";

        // 1. Return the old asset. This closes its assignment and sets its next status.
        AssetReturnManagement.ReturnAsset(OldAssignment."Asset No.", ReturnCondition, Reason);

        // 2. Open a new, linked assignment for the replacement.
        NewAssignment.Init();
        NewAssignment."Document No." := OldAssignment."Document No.";
        NewAssignment."Document Line No." := OldAssignment."Document Line No.";
        NewAssignment."Asset No." := NewAssetNo;
        NewAssignment."Employee No." := EmployeeNo;
        NewAssignment."Expected Return Date" := OldAssignment."Expected Return Date";
        NewAssignment."Replaces Assignment No." := OldAssignmentNo;
        NewAssignment."Replacement Reason" := Reason;
        NewAssignment.Insert(true);

        // 3. Mark the new asset as assigned to the same employee.
        NewAsset.Get(NewAssetNo);
        NewAsset."Asset Status" := NewAsset."Asset Status"::Assigned;
        NewAsset."Responsible Employee" := EmployeeNo;
        NewAsset.Modify(true);
    end;

    local procedure CheckAssetIsAvailable(AssetNo: Code[20])
    var
        Asset: Record "Fixed Asset";
    begin
        Asset.Get(AssetNo);

        if Asset.Blocked then
            Error('Asset %1 is blocked and cannot be assigned.', AssetNo);

        if Asset.Inactive then
            Error('Asset %1 is inactive in Fixed Assets and cannot be assigned.', AssetNo);

        if Asset."Asset Status" <> Asset."Asset Status"::Available then
            Error('Asset %1 is not Available (current status: %2).', AssetNo, Asset."Asset Status");
    end;

    local procedure CloseHeaderIfFullyAssigned(var AssetRequestHeader: Record "Asset Request Header")
    var
        AssetRequestLine: Record "Asset Request Line";
        AllLinesFullyAssigned: Boolean;
    begin
        AssetRequestLine.SetRange("Document No.", AssetRequestHeader."No.");

        if not AssetRequestLine.FindSet() then
            exit;

        AllLinesFullyAssigned := true;

        repeat
            if AssetRequestLine."Assigned Quantity" < AssetRequestLine."Approved Quantity" then
                AllLinesFullyAssigned := false;
        until AssetRequestLine.Next() = 0;

        if AllLinesFullyAssigned then begin
            AssetRequestHeader.Status := AssetRequestHeader.Status::Closed;
            AssetRequestHeader.Modify(true);
        end;
    end;
}