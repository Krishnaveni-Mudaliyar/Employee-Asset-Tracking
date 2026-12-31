page 50104 "Asset Migration Workbench"
{
    Caption = 'Asset Migration Workbench';
    PageType = List;
    SourceTable = "Asset Migration Line";
    ApplicationArea = All;
    UsageCategory = Tasks;
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Legacy Ref."; Rec."Legacy Ref.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the legacy ref..';
                }
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field("Category Code"; Rec."Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the category code.';
                }
                field("Sub Category Code"; Rec."Sub Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sub category code.';
                }
                field("Brand Code"; Rec."Brand Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the brand code.';
                }
                field("Model No."; Rec."Model No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the model no..';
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
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the employee no..';
                }
                field("Assigned Date"; Rec."Assigned Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned date.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the error text.';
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
            action(ImportFile)
            {
                ApplicationArea = All;
                Caption = 'Import Excel';
                ToolTip = 'Import Excel.';

                trigger OnAction()
                var
                    Migration: Codeunit "Asset Migration Management";
                begin
                    Migration.Import();
                    CurrPage.Update(false);
                end;
            }
            action(ValidateLines)
            {
                ApplicationArea = All;
                Caption = 'Validate';
                ToolTip = 'Validate.';

                trigger OnAction()
                var
                    Migration: Codeunit "Asset Migration Management";
                begin
                    Migration.ValidateAll();
                    CurrPage.Update(false);
                end;
            }
            action(CreateAssets)
            {
                ApplicationArea = All;
                Caption = 'Create Assets';
                ToolTip = 'Create Assets.';

                trigger OnAction()
                var
                    Migration: Codeunit "Asset Migration Management";
                begin
                    Migration.CreateAll();
                    CurrPage.Update(false);
                end;
            }
        }
    }
}