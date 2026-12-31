page 50105 "Asset User Locations"
{
    Caption = 'Asset User Locations';
    PageType = List;
    SourceTable = "Asset User Location";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the user id.';
                }
                field("FA Location Code"; Rec."FA Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fa location code.';
                }
            }
        }
    }
}