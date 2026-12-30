tableextension 50052 "Asset Item Ext" extends Item
{
    fields
    {
        field(50063; "Create Asset on Receipt"; Boolean)
        {
            Caption = 'Create Asset on Receipt';
        }
        field(50064; "EAT Asset Category Code"; Code[20])
        {
            Caption = 'EAT Asset Category Code';
            TableRelation = "Asset Category".Code;
        }
    }
}
