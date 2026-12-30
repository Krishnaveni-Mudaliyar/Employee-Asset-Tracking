page 50097 "Asset Incident List"
{
    Caption = 'Asset Incidents';
    PageType = List;
    SourceTable = "Asset Incident";
    CardPageId = "Asset Incident Card";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no..';
                }
                field("Asset No."; Rec."Asset No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the asset no..';
                }
                field("Incident Type"; Rec."Incident Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the incident type.';
                }
                field("Incident Date"; Rec."Incident Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the incident date.';
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the employee no..';
                }
                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status.';
                }
                field("Outcome"; Rec."Outcome")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the outcome.';
                }
            }
        }
    }
}
