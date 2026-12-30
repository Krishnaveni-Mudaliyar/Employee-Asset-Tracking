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
        field(8; "Actioned By"; Code[50])
        {
            Caption = 'Actioned By';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
        }
        field(9; "Due Date"; Date)
        {
            Caption = 'Due Date';
            Editable = false;
        }
        field(10; "Escalate After Days"; Integer)
        {
            Caption = 'Escalate After Days';
            Editable = false;
        }
        field(11; "Escalate To"; Code[50])
        {
            Caption = 'Escalate To';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
        }
        field(12; "Escalated From"; Code[50])
        {
            Caption = 'Escalated From';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
        key(Document; "Document No.", Status, "Stage No.") { }
    }
}