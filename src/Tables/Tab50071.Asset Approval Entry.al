table 50071 "Asset Approval Entry"
{
    Caption = 'Asset Approval Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Asset Request Header"."No.";
        }
        field(3; "Stage No."; Integer)
        {
            Caption = 'Stage No.';
        }
        field(4; "Approver ID"; Code[50])
        {
            Caption = 'Approver ID';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
        }
        field(5; "Status"; Enum "Asset Stage Status")
        {
            Caption = 'Status';
        }
        field(6; "Actioned Date-Time"; DateTime)
        {
            Caption = 'Actioned Date-Time';
        }
        field(7; "Comment"; Text[250])
        {
            Caption = 'Comment';
        }
    }
    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
        key(Document; "Document No.", Status, "Stage No.") { }
    }
}