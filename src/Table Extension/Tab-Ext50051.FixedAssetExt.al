tableextension 50051 "Fixed Asset Ext" extends "Fixed Asset"
{
    fields
    {
        field(50051; "Asset Category Code"; Code[20])
        {
            Caption = 'Asset Category Code';
            DataClassification = CustomerContent;
            TableRelation = "Asset Category".Code;
            trigger OnValidate()
            var
                AssetCategory: Record "Asset Category";
                AssetSubCategory: Record "Asset Sub Category";
            begin
                if "Asset Category Code" = '' then begin
                    if "Asset Sub Category Code" <> '' then
                        Error('Clear the asset sub category before clearing the asset category.');
                    exit;
                end;

                AssetCategory.Get("Asset Category Code");
                if AssetCategory.Blocked then
                    Error(
                        'Asset Category %1 is blocked and cannot be used.',
                        "Asset Category Code");

                if "Asset Sub Category Code" <> '' then begin
                    AssetSubCategory.Get("Asset Sub Category Code");

                    if AssetSubCategory."Category Code" <> "Asset Category Code" then
                        Error(
                            'Asset sub category %1 does not belong to asset category %2.',
                            "Asset Sub Category Code",
                            "Asset Category Code");

                    if AssetSubCategory.Blocked then
                        Error(
                            'Asset Sub Category %1 is blocked and cannot be used.',
                            "Asset Sub Category Code");
                end;
            end;
        }
        field(50052; "Asset Sub Category Code"; Code[20])
        {
            Caption = 'Asset Sub Category Code';
            DataClassification = CustomerContent;
            TableRelation = "Asset Sub Category".Code;

            trigger OnValidate()
            var
                AssetSubCategory: Record "Asset Sub Category";
                AssetCategory: Record "Asset Category";
            begin
                if "Asset Sub Category Code" = '' then
                    exit;

                AssetSubCategory.Get("Asset Sub Category Code");
                AssetSubCategory.TestField("Category Code");

                if AssetSubCategory.Blocked then
                    Error(
                        'Asset Sub Category %1 is blocked and cannot be used.',
                        "Asset Sub Category Code");

                if ("Asset Category Code" <> '') and
                   (AssetSubCategory."Category Code" <> "Asset Category Code")
                then
                    Error(
                        'Asset sub category %1 does not belong to asset category %2.',
                        "Asset Sub Category Code",
                        "Asset Category Code");

                AssetCategory.Get(AssetSubCategory."Category Code");
                if AssetCategory.Blocked then
                    Error(
                        'Asset Category %1 is blocked and cannot be used.',
                        AssetSubCategory."Category Code");

                if "Asset Category Code" = '' then
                    "Asset Category Code" := AssetSubCategory."Category Code";
            end;
        }
        field(50053; "Brand Code"; Code[20])
        {
            Caption = 'Brand Code';
            DataClassification = CustomerContent;
            TableRelation = "Asset Brand".Code;

            trigger OnValidate()
            var
                AssetBrand: Record "Asset Brand";
            begin
                if "Brand Code" = '' then
                    exit;

                AssetBrand.Get("Brand Code");

                if AssetBrand.Blocked then
                    Error(
                        'Asset brand %1 is blocked and cannot be used.',
                        "Brand Code");
            end;
        }
        field(50054; "Model No."; Code[50])
        {
            Caption = 'Model No.';
            DataClassification = CustomerContent;
        }
        field(50055; "Asset Tag No."; Code[50])
        {
            Caption = 'Asset Tag No.';

            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                FixedAsset: Record "Fixed Asset";
            begin
                if "Asset Tag No." = '' then
                    exit;

                FixedAsset.SetRange("Asset Tag No.", "Asset Tag No.");
                FixedAsset.SetFilter("No.", '<>%1', "No.");

                if FixedAsset.FindFirst() then
                    Error(
                        'Asset Tag No. %1 is already used on asset %2.',
                        "Asset Tag No.",
                        FixedAsset."No.");
            end;
        }
        field(50056; "Purchase Date"; Date)
        {
            Caption = 'Purchase Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if ("Purchase Date" <> 0D) and ("Purchase Date" > Today()) then
                    Error('Purchase Date cannot be in the future.');
            end;
        }
        field(50057; "Purchase Cost"; Decimal)
        {
            Caption = 'Purchase Cost';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;

            trigger OnValidate()
            begin
                if "Purchase Cost" < 0 then
                    Error('Purchase Cost cannot be negative.');
            end;
        }
        field(50058; "Asset Status"; Enum "Asset Status")
        {
            Caption = 'Asset Status';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50059; "Asset Condition"; Enum "Asset Condition")
        {
            Caption = 'Asset Condition';
            DataClassification = CustomerContent;
        }
        field(50060; "Warranty Start Date"; Date)
        {
            Caption = 'Warranty Start Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CheckWarrantyDates();
            end;
        }
        field(50061; "Warranty End Date"; Date)
        {
            Caption = 'Warranty End Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CheckWarrantyDates();
            end;
        }
        field(50062; "Tracking Only"; Boolean)
        {
            Caption = 'Tracking Only';
            DataClassification = CustomerContent;
        }

        modify("Serial No.")
        {
            trigger OnAfterValidate()
            var
                FixedAsset: Record "Fixed Asset";
            begin
                if "Serial No." = '' then
                    exit;

                FixedAsset.SetRange("Serial No.", "Serial No.");
                FixedAsset.SetFilter("No.", '<>%1', "No.");

                if FixedAsset.FindFirst() then
                    Error('Serial No. %1 is already used on asset %2.', "Serial No.", FixedAsset."No.");
            end;
        }
    }
    keys
    {
        key(AssetCategory; "Asset Category Code", "Asset Sub Category Code") { }
        key(AssetStatus; "Asset Status") { }
        key(AssetTagNo; "Asset Tag No.") { }
        key(WarrantyEndDate; "Warranty End Date") { }
    }

    procedure GetAssetAge(): Text
    var
        Months: Integer;
    begin
        if ("Purchase Date" = 0D) or ("Purchase Date" > Today()) then
            exit('');

        Months := (Date2DMY(Today(), 3) - Date2DMY("Purchase Date", 3)) * 12 + Date2DMY(Today(), 2) - Date2DMY("Purchase Date", 2);

        if Date2DMY(Today(), 1) < Date2DMY("Purchase Date", 1) then
            Months -= 1;

        exit(StrSubstNo('%1 y %2 m', Months div 12, Months mod 12));
    end;

    local procedure CheckWarrantyDates()
    begin
        if ("Warranty Start Date" <> 0D) and
           ("Warranty End Date" <> 0D) and
           ("Warranty End Date" < "Warranty Start Date")
        then
            Error(
                'Warranty End Date %1 cannot be earlier than Warranty Start Date %2.',
                "Warranty End Date",
                "Warranty Start Date");
    end;
}