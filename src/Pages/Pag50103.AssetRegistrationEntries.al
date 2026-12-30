page 50103 "Asset Registration Entries"
{
    Caption = 'Asset Registration Entries';
    PageType = List;
    SourceTable = "Asset Registration Entry";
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
                field("Receipt No."; Rec."Receipt No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the receipt no..';
                }
                field("Unit No."; Rec."Unit No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the unit no..';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the item no..';
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the receipt date.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the unit cost.';
                }
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the serial no..';
                }
                field("Asset Tag No."; Rec."Asset Tag No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the asset tag no..';
                }
                field("Asset No."; Rec."Asset No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the asset no..';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(CreateAsset)
            {
                ApplicationArea = All;
                Caption = 'Create Asset';
                ToolTip = 'Creates an asset for the selected unit.';
                Image = New;

                trigger OnAction()
                var
                    Registration: Codeunit "Asset Receipt Registration";
                begin
                    CurrPage.SaveRecord();
                    Registration.CreateAsset(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}