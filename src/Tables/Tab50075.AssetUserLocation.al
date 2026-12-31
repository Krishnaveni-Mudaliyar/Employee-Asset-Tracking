table 50075 "Asset User Location"
{
    Caption = 'Asset User Location';
    DataClassification = CustomerContent;
    InherentPermissions = R;

    fields
    {
        field(1; "User ID"; Code[50])
        {
            Caption = 'User ID';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
            NotBlank = true;
        }
        field(2; "FA Location Code"; Code[10])
        {
            Caption = 'FA Location Code';
            TableRelation = "FA Location".Code;
            NotBlank = true;
        }
    }
    keys
    {
        key(PK; "User ID", "FA Location Code") { Clustered = true; }
    }
}
