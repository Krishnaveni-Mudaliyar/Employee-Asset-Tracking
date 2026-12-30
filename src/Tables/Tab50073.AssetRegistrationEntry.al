table 50073 "Asset Registration Entry"
{
    Caption = 'Asset Registration Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Receipt No."; Code[20])
        {
            Caption = 'Receipt No.';
            Editable = false;
        }
        field(2; "Receipt Line No."; Integer)
        {
            Caption = 'Receipt Line No.';
            Editable = false;
        }
        field(3; "Unit No."; Integer)
        {
            Caption = 'Unit No.';
            Editable = false;
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Editable = false;
        }
        field(5; "Description"; Text[100])
        {
            Caption = 'Description';
        }
        field(6; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
            Editable = false;
        }
        field(7; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';
            Editable = false;
        }
        field(8; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
        }
        field(9; "Asset Tag No."; Code[50])
        {
            Caption = 'Asset Tag No.';
        }
        field(10; "Asset No."; Code[20])
        {
            Caption = 'Asset No.';
            TableRelation = "Fixed Asset"."No.";
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Receipt No.", "Receipt Line No.", "Unit No.") { Clustered = true; }
    }
}