page 50100 "Asset Approval Stages"
{
    Caption = 'Asset Approval Stages';
    PageType = List;
    SourceTable = "Asset Approval Stage";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Department Code"; Rec."Department Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Department Code field.', Comment = '%';
                }
                field("Stage No."; Rec."Stage No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Stage No. field.', Comment = '%';
                }
                field("Approver ID"; Rec."Approver ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Approver ID field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Escalate After Days"; Rec."Escalate After Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the escalate after days.';
                }
                field("Escalate To"; Rec."Escalate To")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the escalate to.';
                }
            }
        }
    }
}