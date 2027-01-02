table 50056 "Asset Request Line"
{
    Caption = 'Asset Request Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Asset Request Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = SystemMetadata;
        }
        field(3; "Asset Category Code"; Code[20])
        {
            Caption = 'Asset Category Code';
            TableRelation = "Asset Category".Code;

            trigger OnValidate()
            var
                AssetCategory: Record "Asset Category";
                AssetSubCategory: Record "Asset Sub Category";

            begin
                if "Asset Category Code" = '' then
                    exit;

                AssetCategory.Get("Asset Category Code");
                if AssetCategory.Blocked then
                    Error(
                        'Asset Category %1 is blocked and cannot be requested.',
                        "Asset Category Code");

                if "Asset Sub Category Code" <> '' then begin
                    AssetSubCategory.Get("Asset Sub Category Code");
                    if AssetSubCategory."Category Code" <> "Asset Category Code" then
                        Error(
                            'Asset sub category %1 does not belong to asset category %2.',
                            "Asset Sub Category Code", "Asset Category Code");
                    if AssetSubCategory.Blocked then
                        Error(
                            'Asset sub category %1 is blocked and cannot be requested.',
                            "Asset Sub Category Code");
                end;
            end;
        }
        field(4; "Asset Sub Category Code"; Code[20])
        {
            Caption = 'Asset Sub Category Code';
            TableRelation = "Asset Sub Category".Code;

            trigger OnValidate()
            var
                AssetSubCategory: Record "Asset Sub Category";
                AssetCategory: Record "Asset Category";
            begin
                if "Asset Sub Category Code" = '' then
                    exit;

                AssetSubCategory.Get("Asset Sub Category Code");

                if AssetSubCategory.Blocked then
                    Error(
                        'Asset sub category %1 is blocked and cannot be requested.',
                        "Asset Sub Category Code");

                if AssetSubCategory."Category Code" <> '' then begin
                    AssetCategory.Get(AssetSubCategory."Category Code");
                    if AssetCategory.Blocked then
                        Error(
                            'Asset Category %1 is blocked and cannot be requested.',
                            AssetSubCategory."Category Code");
                end;

                if ("Asset Category Code" <> '') and
                        (AssetSubCategory."Category Code" <> "Asset Category Code")
                        then
                    Error(
                        'Asset sub category %1 does not belong to asset category %2.',
                        "Asset Sub Category Code",
                        "Asset Category Code");
            end;
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(6; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;

            trigger OnValidate()
            begin
                if Quantity <= 0 then
                    Error(
                        'Quantity must be greater than zero.');
            end;
        }
        field(7; "Approved Quantity"; Decimal)
        {
            Caption = 'Approved Quantity';
            DecimalPlaces = 0 : 0;

            trigger OnValidate()
            begin
                if "Approved Quantity" < 0 then
                    Error(
                        'Approved Quantity cannot be negative.');

                if "Approved Quantity" > Quantity then
                    Error(
                        'Approved Quantity cannot be greater than quantity.');
            end;
        }
        field(8; "Assigned Quantity"; Decimal)
        {
            Caption = 'Assigned Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;

            trigger OnValidate()
            begin
                if "Assigned Quantity" < 0 then
                    Error(
                        'Assigned Quantity cannot be negative.');

                if "Assigned Quantity" > "Approved Quantity" then
                    Error(
                        'Assigned Quantity cannot be greater than Approved Quantity.');
            end;
        }
        field(9; Status; Enum "Asset Request Status")
        {
            Caption = 'Status';
        }
        field(10; "Expected Return Date"; Date)
        {
            Caption = 'Expected Return Date';

            trigger OnValidate()
            begin
                if ("Expected Return Date" <> 0D) and ("Expected Return Date" < Today()) then
                    Error('The expected return date cannot be in the past.');
            end;
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Category; "Asset Category Code", "Asset Sub Category Code") { }
    }
}