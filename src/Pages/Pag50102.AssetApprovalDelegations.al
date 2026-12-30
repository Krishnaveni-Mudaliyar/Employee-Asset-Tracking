page 50102 "Asset Approval Delegations"
{
    Caption = 'Asset Approval Delegations';
    PageType = List;
    SourceTable = "Asset Approval Delegation";
    ApplicationArea = All;
    UsageCategory = Lists;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Approver ID"; Rec."Approver ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the approver id.';
                }
                field("Delegate ID"; Rec."Delegate ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delegate id.';
                }
                field("From Date"; Rec."From Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the from date.';
                }
                field("To Date"; Rec."To Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the to date.';
                }
                field("Reason"; Rec."Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason.';
                }
            }
        }
    }
}