page 50010 "Asset Assignment List"
{
    ApplicationArea = All;
    Caption = 'Asset Assignments';
    PageType = List;
    SourceTable = "Asset Assignment";
    CardPageId = "Asset Assignment Card";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                }
                field("Asset No."; Rec."Asset No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Asset No. field.', Comment = '%';
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Employee No. field.', Comment = '%';
                }
                field("Assignment Date"; Rec."Assignment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Assignment Date field.', Comment = '%';
                }
                field("Expected Return Date"; Rec."Expected Return Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the asset is expected to be returned.';
                }
                field("Original Return Date"; Rec."Original Return Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the first return date, before any extension.';
                }
                field("Extension Count"; Rec."Extension Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how many times the return date has been extended.';
                }
                field("Last Extension Reason"; Rec."Last Extension Reason")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ToolTip = 'Specifies the reason given for the most recent extension.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this assignment is still active.';
                }
                field("Assigned By"; Rec."Assigned By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Assigned By field.', Comment = '%';
                }
                field(Acknowledged; Rec.Acknowledged)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the employee has confirmed receiving the asset.';
                }
                field("Acknowledged Date"; Rec."Acknowledged Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the employee confirmed receiving the asset.';
                }
                field("Acknowledged By"; Rec."Acknowledged By")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ToolTip = 'Specifies the user who recorded the acknowledgement.';
                }
                field("Replaces Assignment No."; Rec."Replaces Assignment No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ToolTip = 'Specifies the earlier assignment that this one replaced.';
                }
                field("Replacement Reason"; Rec."Replacement Reason")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ToolTip = 'Specifies why the earlier asset was replaced.';
                }
                field("Assignment Type"; Rec."Assignment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the asset is permanent or on a temporary loan.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(PrintHandover)
            {
                ApplicationArea = All;
                Caption = 'Print Handover';
                Image = Report;
                ToolTip = 'Runs the handover report for the selected assignments.';

                trigger OnAction()
                var
                    SelectedRec: Record "Asset Assignment";
                begin
                    CurrPage.SetSelectionFilter(SelectedRec);
                    Report.Run(Report::"Asset Handover", true, false, SelectedRec);
                end;
            }
            action(ReturnAsset)
            {
                ApplicationArea = All;
                Caption = 'Return Asset';
                Image = ReturnShipment;
                Enabled = Rec.Active;
                ToolTip = 'Return the asset on the selected assignment.';

                trigger OnAction()
                var
                    AssetReturnManagement: Codeunit "Asset Return Management";
                    ReturnAssetDialog: Page "Return Asset Dialog";
                begin
                    if ReturnAssetDialog.RunModal() <> Action::OK then
                        exit;

                    AssetReturnManagement.ReturnAsset(
                        Rec."Asset No.", ReturnAssetDialog.GetCondition(), ReturnAssetDialog.GetRemarks());
                    CurrPage.Update(false);
                end;
            }
            action(TransferAsset)
            {
                ApplicationArea = All;
                Caption = 'Transfer Asset';
                Image = TransferOrder;
                Enabled = Rec.Active;
                ToolTip = 'Transfer the asset on the selected assignment.';

                trigger OnAction()
                var
                    AssetTransferManagement: Codeunit "Asset Transfer Management";
                    TransferAssetDialog: Page "Transfer Asset Dialog";
                begin
                    if TransferAssetDialog.RunModal() <> Action::OK then
                        exit;

                    AssetTransferManagement.TransferAsset(
                        Rec."Asset No.", TransferAssetDialog.GetToEmployeeNo(),
                        TransferAssetDialog.GetToLocationCode(), TransferAssetDialog.GetRemarks());
                    CurrPage.Update(false);
                end;
            }
            action(AcknowledgeHandover)
            {
                ApplicationArea = All;
                Caption = 'Acknowledge Handover';
                Image = Approve;
                Enabled = Rec.Active and (not Rec.Acknowledged);
                ToolTip = 'Records that the employee has received this asset.';

                trigger OnAction()
                var
                    AssetAssignmentManagement: Codeunit "Asset Assignment Management";
                begin
                    AssetAssignmentManagement.AcknowledgeHandover(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(ExtendReturnDate)
            {
                ApplicationArea = All;
                Caption = 'Extend Return Date';
                Image = ChangeDate;
                Enabled = Rec.Active;
                ToolTip = 'Moves the expected return date forward and records why.';

                trigger OnAction()
                var
                    AssetAssignmentManagement: Codeunit "Asset Assignment Management";
                    ExtendAssignmentDialog: Page "Extend Assignment Dialog";
                begin
                    ExtendAssignmentDialog.SetCurrentDate(Rec."Expected Return Date");
                    if ExtendAssignmentDialog.RunModal() <> Action::OK then
                        exit;

                    AssetAssignmentManagement.ExtendReturnDate(
                        Rec,
                        ExtendAssignmentDialog.GetNewReturnDate(),
                        ExtendAssignmentDialog.GetReason());
                    CurrPage.Update(false);
                end;
            }
            action(ReplaceAsset)
            {
                ApplicationArea = All;
                Caption = 'Replace Asset';
                Image = ReplaceContact;
                Enabled = Rec.Active;
                ToolTip = 'Returns this asset and assigns a different one to the same employee.';

                trigger OnAction()
                var
                    AssetAssignmentManagement: Codeunit "Asset Assignment Management";
                    ReplaceAssetDialog: Page "Replace Asset Dialog";
                begin
                    ReplaceAssetDialog.SetAssetToReplace(Rec."Asset No.");
                    if ReplaceAssetDialog.RunModal() <> Action::OK then
                        exit;

                    AssetAssignmentManagement.ReplaceAsset(
                        Rec,
                        ReplaceAssetDialog.GetNewAssetNo(),
                        ReplaceAssetDialog.GetCondition(),
                        ReplaceAssetDialog.GetReason());
                    CurrPage.Update(false);
                end;
            }
        }
    }
}