table 50068 "Asset Assignment Accessory"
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
            NotBlank = true;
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
        // field(8; "Waived"; Boolean)
        // {
        //     Caption = 'Waived';
        // }
        // field(9; "Waiver Reason"; Text[250])
        // {
        //     Caption = 'Waiver Reason';
        // }
        // field(10; "Employee No."; Code[20])
        // {
        //     Caption = 'Employee No.';
        //     FieldClass = FlowField;
        //     CalcFormula = lookup("Asset Assignment"."Employee No." where("No." = field("Assignment No.")));
        //     Editable = false;
        // }
        // field(11; "Assignment Active"; Boolean)
        // {
        //     Caption = 'Assignment Active';
        //     FieldClass = FlowField;
        //     CalcFormula = lookup("Asset Assignment".Active where("No." = field("Assignment No.")));
        //     Editable = false;
        // }
    }
    keys
    {
        key(PK; "Assignment No.", "Line No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        TestField("Assignment No.");
        TestField(Description);
        if Returned then
            "Returned Date" := Today();
    end;
}