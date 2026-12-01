page 50041 "Replace Asset Dialog"
{
    Caption = 'Replace Asset';
    PageType = StandardDialog;

    layout
    {
        area(Content)
        {
            group(General)
            {
                ShowCaption = false;

                field(AssetToReplaceField; AssetToReplace)
                {
                    ApplicationArea = All;
                    Caption = 'Asset To Replace';
                    Editable = false;
                    ToolTip = 'Specifies the asset that is being returned';
                }
                field(ReturnConditionFiekd; ReturnCondition)
                {
                    ApplicationArea = All;
                    Caption = 'Condition of Returned Asset';
                    ToolTip = 'Specifies the condition of the asset being returned. This decides its next status.';
                }
                field(NewAssetNoField; NewAssetNo)
                {
                    ApplicationArea = All;
                    Caption = 'Replacement Asset No.';
                    ToolTip = 'Specifies the available asset that takes its place.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        FixedAsset: Record "Fixed Asset";
                        FixedAssetList: Page "Fixed Asset List";

                    begin
                        FixedAsset.SetRange("Asset Status", FixedAsset."Asset Status"::Available);
                        FixedAsset.SetRange(Blocked, false);
                        FixedAssetList.SetTableView(FixedAsset);
                        FixedAssetList.LookupMode(true);

                        if FixedAssetList.RunModal() = Action::LookupOK then begin
                            FixedAssetList.GetRecord(FixedAsset);
                            Text := FixedAsset."No.";
                            exit(true);
                        end;
                    end;
                }
                field(ReasonField; Reason)
                {
                    ApplicationArea = All;
                    Caption = 'Reason';
                    ToolTip = 'Specifies why the asset is being replaced, for example faulty or upgrade.';
                }
            }
        }
    }
    var
        AssetToReplace: Code[20];
        ReturnCondition: Enum "Asset Condition";
        NewAssetNo: Code[20];
        Reason: Text[250];

    trigger OnOpenPage()
    begin
        ReturnCondition := ReturnCondition::Damaged;
    end;

    procedure SetAssetToReplace(AssetNo: Code[20])
    begin
        AssetToReplace := AssetNo;
    end;

    procedure GetCondition(): Enum "Asset Condition"
    begin
        exit(ReturnCondition);
    end;

    procedure GetNewAssetNo(): Code[20]
    begin
        exit(NewAssetNo);
    end;

    procedure GetReason(): Text[250]
    begin
        exit(Reason);
    end;
}