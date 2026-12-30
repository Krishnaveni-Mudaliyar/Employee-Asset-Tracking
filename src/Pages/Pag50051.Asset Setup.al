page 50051 "Asset Setup"
{
    ApplicationArea = All;
    Caption = 'Asset Setup';
    PageType = Card;
    SourceTable = "Asset Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';

                field("Asset Nos."; Rec."Asset Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Asset Nos. field.', Comment = '%';
                }
                field("Asset Request Nos."; Rec."Asset Request Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Asset Request Nos. field.', Comment = '%';
                }
                field("Assignment Nos."; Rec."Assignment Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Assignment Nos. field.', Comment = '%';
                }
                field("Return Nos."; Rec."Return Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Return Nos. field.', Comment = '%';
                }
                field("Transfer Nos."; Rec."Transfer Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer Nos. field.', Comment = '%';
                }
                field("Maintenance Nos."; Rec."Maintenance Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Maintenance Nos. field.', Comment = '%';
                }
                field("Disposal Nos."; Rec."Disposal Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Disposal Nos. field.', Comment = '%';
                }
                field("Incident Nos."; Rec."Incident Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the incident nos..';
                }
                field("Clearance Nos."; Rec."Clearance Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series used for asset clearance documents.';
                }
                field("Use Approval Stages"; Rec."Use Approval Stages")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the use approval stages.';
                }
            }
            group(Alerts)
            {
                Caption = 'Alerts';

                field("Warranty Alert Lead Days"; Rec."Warranty Alert Lead Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how many days before warranty end a notification is raised.';
                }
                field("Alert Recipient User ID"; Rec."Alert Recipient User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the user who receives warranty expiry notifications.';
                }
            }
            group(StocktakeSetup)
            {
                Caption = 'Stocktake';

                field("Stocktake Nos."; Rec."Stocktake Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series used for asset stocktakes.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(EnableChangeLog)
            {
                ApplicationArea = All;
                Caption = 'Enable Change Log';
                Image = Setup;
                ToolTip = 'Activate the change log and logs inserts, changes and deletes on the asset tracking tables.';

                trigger OnAction()
                var
                    AssetChangeLogManagement: Codeunit "Asset Change Log Management";
                begin
                    AssetChangeLogManagement.EnableChangeLog();
                    Message('Change Log enables for asset tracking tables.');
                end;
            }
            action(ChangeLogEntries)
            {
                ApplicationArea = All;
                Caption = 'Change Log Entries';
                Image = ChangeLog;
                RunObject = page "Change Log Entries";
                ToolTip = 'Opens the change log entries';
            }
        }
    }
}