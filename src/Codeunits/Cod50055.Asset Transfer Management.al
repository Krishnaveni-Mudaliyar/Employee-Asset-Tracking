codeunit 50055 "Asset Transfer Management"
{
    procedure TransferAsset(AssetNo: Code[20]; ToEmployeeNo: Code[20]; ToLocationCode: Code[20]; Remarks: Text[250])
    var
        Asset: Record "Fixed Asset";
        OldAssignment: Record "Asset Assignment";
        NewAssignment: Record "Asset Assignment";
        AssetTransfer: Record "Asset Transfer";
        Employee: Record Employee;
        AssetEvents: Codeunit "Asset Events";
        IsHandled: Boolean;
    begin
        AssetEvents.OnBeforeTransferAsset(AssetNo, ToEmployeeNo, IsHandled);
        if IsHandled then
            exit;

        Asset.Get(AssetNo);

        if Asset."Asset Status" = Asset."Asset Status"::"Under Maintenance" then
            Error('Asset %1 is under maintenance and cannot be transferred.', AssetNo);

        if Asset."Asset Status" <> Asset."Asset Status"::Assigned then
            Error('Asset %1 is not currently Assigned and cannot be transferred.', AssetNo);

        Employee.Get(ToEmployeeNo);
        if Employee.Status <> Employee.Status::Active then
            Error('Employee %1 is not active and cannot receive assets.', ToEmployeeNo);

        OldAssignment.SetRange("Asset No.", AssetNo);
        OldAssignment.SetRange(Active, true);
        if not OldAssignment.FindLast() then
            Error('No active assignment was found for asset %1.', AssetNo);

        if OldAssignment."Employee No." = ToEmployeeNo then
            Error('Asset %1 is already assigned to employee %2.', AssetNo, ToEmployeeNo);

        AssetTransfer.Init();
        AssetTransfer."Asset No." := AssetNo;
        AssetTransfer."From Employee No." := OldAssignment."Employee No.";
        AssetTransfer."To Employee No." := ToEmployeeNo;
        AssetTransfer."From Location Code" := Asset."FA Location Code";
        AssetTransfer."To Location Code" := ToLocationCode;
        AssetTransfer.Remarks := Remarks;
        AssetTransfer.Insert(true);

        OldAssignment.Active := false;
        OldAssignment.Modify(true);

        NewAssignment.Init();
        NewAssignment."Document No." := OldAssignment."Document No.";
        NewAssignment."Document Line No." := OldAssignment."Document Line No.";
        NewAssignment."Asset No." := AssetNo;
        NewAssignment."Employee No." := ToEmployeeNo;
        NewAssignment.Insert(true);
        NewAssignment."Expected Return Date" := OldAssignment."Expected Return Date";
        NewAssignment.Modify(true);
        MoveAccessories(OldAssignment."No.", NewAssignment."No.");

        if ToLocationCode <> '' then
            Asset."FA Location Code" := ToLocationCode;
        Asset."Responsible Employee" := ToEmployeeNo;
        Asset.Modify(true);
        AssetEvents.OnAfterTransferAsset(AssetTransfer, Asset);
    end;


    local procedure MoveAccessories(FromNo: Code[20]; ToNo: Code[20])
    var
        Accessory: Record "Asset Assignment Accessory";
        NewAccessory: Record "Asset Assignment Accessory";
    begin
        Accessory.SetRange("Assignment No.", FromNo);
        Accessory.SetRange(Returned, false);
        Accessory.SetRange(Waived, false);
        if Accessory.FindSet() then
            repeat
                NewAccessory := Accessory;
                NewAccessory."Assignment No." := ToNo;
                NewAccessory.Insert(true);
                Accessory.Delete(true);
            until Accessory.Next() = 0;
    end;
}