pageextension 50054 "Asset Item Card Ext" extends "Item Card"
{
    layout
    {
        addlast(content)
        {
            group(AssetTracking)
            {
                Caption = 'Asset Tracking';

                field("Create Asset on Receipt"; Rec."Create Asset on Receipt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the create asset on receipt.';
                }
                field("EAT Asset Category Code"; Rec."EAT Asset Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the eat asset category code.';
                }
            }
        }
    }
}