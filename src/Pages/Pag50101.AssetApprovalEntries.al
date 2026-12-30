page 50101 "Asset Approval Entries"
{
    Caption = 'Asset Approval Entries';
    PageType = List;
    SourceTable = "Asset Approval Entry";
    ApplicationArea = All;
    UsageCategory = Lists;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the document no..';
                }
                field("Stage No."; Rec."Stage No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the stage no..';
                }
                field("Approver ID"; Rec."Approver ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the approver id.';
                }
                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the status.';
                }
                field("Actioned Date-Time"; Rec."Actioned Date-Time")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the actioned date-time.';
                }
                field("Due Date"; Rec."Due Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the due date.';
                }
                field("Actioned By"; Rec."Actioned By")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the actioned by.';
                }
                field("Escalated From"; Rec."Escalated From")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the escalated from.';
                }
                field("Comment"; Rec."Comment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the comment.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ApproveEntry)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                ToolTip = 'Approve the selected request.';
                Image = Approve;

                trigger OnAction()
                var
                    StageApproval: Codeunit "Asset Stage Approval";
                begin
                    CurrPage.SaveRecord();
                    StageApproval.Approve(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(RejectEntry)
            {
                ApplicationArea = All;
                Caption = 'Reject';
                ToolTip = 'Reject the selected request.';
                Image = Reject;

                trigger OnAction()
                var
                    StageApproval: Codeunit "Asset Stage Approval";
                begin
                    CurrPage.SaveRecord();
                    StageApproval.Reject(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}