codeunit 50077 "Asset Receipt Registration"
{
    // Only stages entries during posting. Assets are created afterwards by a user.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterPurchRcptLineInsert', '', false, false)]
    [InherentPermissions(PermissionObjectType::TableData, Database::"Asset Registration Entry", 'RI')]
    local procedure StageOnReceipt(PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        Item: Record Item;
        Entry: Record "Asset Registration Entry";
        UnitNo: Integer;
    begin
        if PurchRcptLine.IsTemporary() or (PurchRcptLine.Type <> PurchRcptLine.Type::Item) or (PurchRcptLine.Quantity <= 0) then
            exit;
        if not Item.Get(PurchRcptLine."No.") then
            exit;
        if not Item."Create Asset on Receipt" then
            exit;

        for UnitNo := 1 to Round(PurchRcptLine.Quantity, 1, '<') do
            if not Entry.Get(PurchRcptLine."Document No.", PurchRcptLine."Line No.", UnitNo) then begin
                Entry.Init();
                Entry."Receipt No." := PurchRcptLine."Document No.";
                Entry."Receipt Line No." := PurchRcptLine."Line No.";
                Entry."Unit No." := UnitNo;
                Entry."Item No." := Item."No.";
                Entry.Description := PurchRcptLine.Description;
                Entry."Unit Cost" := PurchRcptLine."Direct Unit Cost";
                Entry."Receipt Date" := PurchRcptLine."Posting Date";
                Entry.Insert();
            end;
    end;

    // Unit cost is in the purchase document currency.
    procedure CreateAsset(var Entry: Record "Asset Registration Entry")
    var
        Item: Record Item;
        FixedAsset: Record "Fixed Asset";
    begin
        Entry.LockTable();
        Entry.Get(Entry."Receipt No.", Entry."Receipt Line No.", Entry."Unit No.");
        if Entry."Asset No." <> '' then
            Error('Asset %1 is already created for this unit.', Entry."Asset No.");
        Entry.TestField("Serial No.");

        FixedAsset.SetRange("Serial No.", Entry."Serial No.");
        if not FixedAsset.IsEmpty() then
            Error('Serial number %1 already belongs to another asset.', Entry."Serial No.");

        Item.Get(Entry."Item No.");
        FixedAsset.Reset();
        FixedAsset.Init();
        FixedAsset."No." := '';
        FixedAsset.Insert(true);
        FixedAsset.Validate(Description, Entry.Description);
        FixedAsset.Validate("Asset Category Code", Item."EAT Asset Category Code");
        FixedAsset.Validate("Serial No.", Entry."Serial No.");
        FixedAsset.Validate("Asset Tag No.", Entry."Asset Tag No.");
        FixedAsset."Purchase Date" := Entry."Receipt Date";
        FixedAsset."Purchase Cost" := Entry."Unit Cost";
        FixedAsset."Asset Status" := FixedAsset."Asset Status"::Available;
        FixedAsset."Asset Condition" := FixedAsset."Asset Condition"::Good;
        FixedAsset."Tracking Only" := true;
        FixedAsset.Modify(true);

        Entry."Asset No." := FixedAsset."No.";
        Entry.Modify(true);
    end;
}