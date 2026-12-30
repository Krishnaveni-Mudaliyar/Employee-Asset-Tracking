page 50099 "Missing Accessories"
{
    Caption = 'Missing Accessories';
    PageType = List;
    SourceTable = "Asset Assignment Accessory";
    SourceTableView = where(Returned = const(false), Waived = const(false), "Assignment Active" = const(false));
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
                field("Assignment No."; Rec."Assignment No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the assignment no..';
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the employee no..';
                }
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the description.';
                }
                field("Quantity"; Rec."Quantity")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the quantity.';
                }
                field("Returned"; Rec."Returned")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the returned.';
                }
                field("Waived"; Rec."Waived")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the waived.';
                }
                field("Waiver Reason"; Rec."Waiver Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the waiver reason.';
                }
            }
        }
    }
}