table 50017 "Asset Assignment Accessory"
{
    Caption = 'Asset Assignment Accessory';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Assignment No."; Code[20])
        {
            Caption = 'Assignment No.';
            TableRelation = "Asset Assignment"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(4; Quantity; Integer)
        {
            Caption = 'Quantity';
            InitValue = 1;
            MinValue = 1;
        }
        field(5; Returned; Boolean)
        {
            Caption = 'Returned';

            trigger OnValidate()
            begin
                if Returned then
                    "Returned Date" := Today()
                else
                    "Returned Date" := 0D;
            end;
        }
        field(6; "Returned Date"; Date)
        {
            Caption = 'Returned Date';
            Editable = false;
        }
        field(7; Remarks; Text[250])
        {
            Caption = 'Remarks';
        }
    }
    keys
    {
        key(PK; "Assignment No.", "Line No.")
        {
            Clustered = true;
        }
    }
}