table 50069 "Asset Incident"
{
    Caption = 'Asset Incident';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
        }
        field(2; "Asset No."; Code[20])
        {
            Caption = 'Asset No.';
            TableRelation = "Fixed Asset"."No.";
            NotBlank = true;
        }
        field(3; "Incident Type"; Enum "Asset Incident Type")
        {
            Caption = 'Incident Type';
        }
        field(4; "Incident Date"; Date)
        {
            Caption = 'Incident Date';
        }
        field(5; "Employee No"; Code[20])
        {
            Caption = 'Employee No';
            TableRelation = Employee."No.";
            Editable = false;
        }
        field(6; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(7; Status; Enum "Asset Incident Status")
        {
            Caption = 'Status';
            Editable = false;
        }
        field(8; Outcome; Enum "Asset Incident Outcome")
        {
            Caption = 'Outcome';
        }
        field(9; Resolution; Text[250])
        {
            Caption = 'Resolution';
        }
        field(10; "Closed Date"; Date)
        {
            Caption = 'Closed Date';
            Editable = false;
        }
        field(11; "Reported By"; Code[50])
        {
            Caption = 'Reported By';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(Asset; "Asset No.", Status) { }
    }

    trigger OnInsert()
    var
        AssetSetup: Record "Asset Setup";
        NoSeries: Codeunit "No. Series";

    begin
        if "No." = '' then begin
            AssetSetup.Get();
            AssetSetup.TestField("Incident Nos.");
            "No." := NoSeries.GetNextNo(AssetSetup."Incident Nos.", WorkDate(), true);
        end;
        "Reported By" := CopyStr(UserId(), 1, MaxStrLen("Reported By"));
    end;

    trigger OnDelete()
    begin
        Error('Asset incidents are kept for audit and cannot be deleted.');
    end;
}