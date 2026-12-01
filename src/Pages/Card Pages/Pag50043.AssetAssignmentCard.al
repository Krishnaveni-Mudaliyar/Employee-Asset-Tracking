page 50043 "Asset Assignment Card"
{
    Caption = 'Asset Assignment';
    PageType = Card;
    SourceTable = "Asset Assignment";
    UsageCategory = None;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of this assignment.';
                }
                field("Asset No."; Rec."Asset No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the asset that was handed over.';
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the employee who holds the asset.';
                }
                field("Assignment Date"; Rec."Assignment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the asset was handed over.';
                }
                field("Expected Return Date"; Rec."Expected Return Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the asset is expected to be returned.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the assignment is still active.';
                }
            }
            group(Handover)
            {
                Caption = 'Handover';
                Editable = false;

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
            }
            group(Changes)
            {
                Caption = 'Changes';
                Editable = false;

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
                    ToolTip = 'Specifies the reason given for the most recent extension.';
                }
                field("Replaces Assignment No."; Rec."Replaces Assignment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the earlier assignment that this one replaced.';
                }
                field("Replacement Reason"; Rec."Replacement Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies why the earlier asset was replaced.';
                }
            }
            part(Accessories; "Asset Accessories Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Assignment No." = field("No.");
            }
        }
    }
}