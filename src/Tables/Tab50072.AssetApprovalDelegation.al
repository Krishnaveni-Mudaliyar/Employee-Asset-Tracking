table 50072 "Asset Approval Delegation"
{
    Caption = 'Asset Approval Delegation';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Approver ID"; Code[50])
        {
            Caption = 'Approver ID';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
            NotBlank = true;
        }
        field(2; "From Date"; Date)
        {
            Caption = 'From Date';
        }
        field(3; "To Date"; Date)
        {
            Caption = 'To Date';
        }
        field(4; "Delegate ID"; Code[50])
        {
            Caption = 'Delegate ID';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
        }
        field(5; "Reason"; Text[100])
        {
            Caption = 'Reason';
        }
    }
    keys
    {
        key(PK; "Approver ID", "From Date") { Clustered = true; }
    }

    trigger OnInsert()
    begin
        CheckEntry();
    end;

    trigger OnModify()
    begin
        CheckEntry();
    end;

    local procedure CheckEntry()
    begin
        TestField("From Date");
        TestField("To Date");
        TestField("Delegate ID");
        if "To Date" < "From Date" then
            Error('To Date cannot be before From Date.');
        if "Delegate ID" = "Approver ID" then
            Error('The delegate must be a different user.');
    end;
}
