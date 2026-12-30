table 50070 "Asset Approval Stage"
{
    Caption = 'Asset Approval Stage';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
        }
        field(2; "Stage No."; Integer)
        {
            Caption = 'Stage No.';
            MinValue = 1;
        }
        field(3; "Approver ID"; Code[50])
        {
            Caption = 'Approver ID';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
            NotBlank = true;
        }
        field(4; "Description"; Text[100])
        {
            Caption = 'Description';
        }
    }
    keys
    {
        key(PK; "Department Code", "Stage No.", "Approver ID") { Clustered = true; }
    }
}
