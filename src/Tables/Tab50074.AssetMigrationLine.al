table 50074 "Asset Migration Line"
{
    Caption = 'Asset Migration Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Legacy Ref."; Code[30])
        {
            Caption = 'Legacy Ref.';
        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Category Code"; Code[20])
        {
            Caption = 'Category Code';
        }
        field(4; "Sub Category Code"; Code[20])
        {
            Caption = 'Sub Category Code';
        }
        field(5; "Brand Code"; Code[20])
        {
            Caption = 'Brand Code';
        }
        field(6; "Model No."; Code[50])
        {
            Caption = 'Model No.';
        }
        field(7; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
        }
        field(8; "Asset Tag No."; Code[50])
        {
            Caption = 'Asset Tag No.';
        }
        field(9; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
        }
        field(10; "Assigned Date"; Date)
        {
            Caption = 'Assigned Date';
        }
        field(11; "Error Text"; Text[250])
        {
            Caption = 'Error Text';
            Editable = false;
        }
        field(12; "Asset No."; Code[20])
        {
            Caption = 'Asset No.';
            TableRelation = "Fixed Asset"."No.";
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Legacy Ref.") { Clustered = true; }
    }
}