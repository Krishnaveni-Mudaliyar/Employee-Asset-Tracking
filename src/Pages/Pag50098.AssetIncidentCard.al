page 50098 "Asset Incident Card"
{
    Caption = 'Asset Incident';
    PageType = Card;
    SourceTable = "Asset Incident";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = Rec.Status = Rec.Status::Open;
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
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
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
                field("Resolution"; Rec."Resolution")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resolution.';
                }
                field("Closed Date"; Rec."Closed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the closed date.';
                }
                field("Reported By"; Rec."Reported By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reported by.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ConfirmIncident)
            {
                ApplicationArea = All;
                Caption = 'Confirm Incident';
                ToolTip = 'Blocks the asset while the incident is open.';
                Image = Approve;

                trigger OnAction()
                var
                    IncidentMgt: Codeunit "Asset Incident Management";
                begin
                    CurrPage.SaveRecord();
                    IncidentMgt.Confirm(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(CloseIncident)
            {
                ApplicationArea = All;
                Caption = 'Close Incident';
                ToolTip = 'Applies the outcome and closes the incident.';
                Image = Close;

                trigger OnAction()
                var
                    IncidentMgt: Codeunit "Asset Incident Management";
                begin
                    CurrPage.SaveRecord();
                    IncidentMgt.CloseIncident(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
