page 50093 "Asset Accessories Subpage"
{
    Caption = 'Asset Accessories ';
    PageType = ListPart;
    SourceTable = "Asset Assignment Accessory";

    layout
    {
        area(Content)
        {
            repeater(Accessories)
            {
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the accessory, for example charger, laptop bag or mouse.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how many of this accessory were handed over.';
                }
                field(Returned; Rec.Returned)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the accessory has been given back.';
                }
                field("Returned Date"; Rec."Returned Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the accessory was given back.';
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
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a note about this accessory, for example if it is damaged or missing.';
                }
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    var
        Accessory: Record "Asset Assignment Accessory";
    begin
        Accessory.SetRange("Assignment No.", Rec."Assignment No.");
        if Accessory.FindLast() then
            Rec."Line No." := Accessory."Line No." + 10000
        else
            Rec."Line No." := 10000;
    end;
}