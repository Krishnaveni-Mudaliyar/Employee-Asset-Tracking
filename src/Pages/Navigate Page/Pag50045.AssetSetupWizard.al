page 50045 "Asset Setup Wizard"
{
    Caption = 'Asset Tracking Setup';
    PageType = NavigatePage;
    SourceTable = "Asset Setup";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(WelcomeStep)
            {
                Caption = 'Welcome';
                Visible = WelcomeVisible;

                group(WelcomeText)
                {
                    Caption = 'Welcome to Asset Tracking';
                    InstructionalText = 'This guide sets up asset tracking for employees: requests, assignments, returns, transfers, maintenance, disposal and clearance when someone leaves. It takes about five minutes.';
                }
            }
            group(NumberSeriesStep)
            {
                Caption = 'Number series';
                Visible = NumberSeriesVisible;
                InstructionalText = 'Choose a number series for each document, or choose Create Default Series to create them for you.';

                field("Asset Request Nos."; Rec."Asset Request Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for asset requests.';
                }
                field("Assignment Nos."; Rec."Assignment Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for assignments.';
                }
                field("Return Nos."; Rec."Return Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for returns.';
                }
                field("Transfer Nos."; Rec."Transfer Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for transfers.';
                }
                field("Maintenance Nos."; Rec."Maintenance Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for maintenance.';
                }
                field("Disposal Nos."; Rec."Disposal Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for disposals.';
                }
                field("Stocktake Nos."; Rec."Stocktake Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for stocktakes.';
                }
                field("Clearance Nos."; Rec."Clearance Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for asset clearances.';
                }
            }
            group(AlertsStep)
            {
                Caption = 'Alerts';
                Visible = AlertsVisible;
                InstructionalText = 'Choose who receives warranty alerts, and how many days before a warranty ends the alert is raised.';

                field("Warranty Alert Lead Days"; Rec."Warranty Alert Lead Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how many days before a warranty ends the alert is raised.';
                }
                field("Alert Recipient User ID"; Rec."Alert Recipient User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the user who receives warranty alerts.';
                }
            }
            group(FinishStep)
            {
                Caption = 'Finish';
                Visible = FinishVisible;

                group(FinishText)
                {
                    Caption = 'You are ready';
                    InstructionalText = 'Choose Finish to save the setup. You can also create sample categories, assets and requests to try the module out. Use sample data only in a test company.';
                }
                field(CreateSampleDataField; CreateSampleData)
                {
                    ApplicationArea = All;
                    Caption = 'Create sample data';
                    ToolTip = 'Specifies whether sample categories, assets, requests and assignments are created when you finish.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(CreateDefaultSeries)
            {
                ApplicationArea = All;
                Caption = 'Create Default Series';
                Image = NumberSetup;
                Visible = NumberSeriesVisible;
                InFooterBar = true;
                ToolTip = 'Creates a number series for every empty field on this page.';

                trigger OnAction()
                var
                    AssetInstall: Codeunit "Asset Install";
                begin
                    AssetInstall.InitNoSeries(Rec);
                    Rec.Modify();
                    CurrPage.Update(false);
                end;
            }
            action(ActionBack)
            {
                ApplicationArea = All;
                Caption = 'Back';
                Image = PreviousRecord;
                Enabled = BackEnabled;
                InFooterBar = true;
                ToolTip = 'Goes back to the previous step.';

                trigger OnAction()
                begin
                    ChangeStep(-1);
                end;
            }
            action(ActionNext)
            {
                ApplicationArea = All;
                Caption = 'Next';
                Image = NextRecord;
                Enabled = NextEnabled;
                InFooterBar = true;
                ToolTip = 'Goes to the next step.';

                trigger OnAction()
                begin
                    if Step = 2 then
                        Rec.TestField("Asset Request Nos.");

                    ChangeStep(1);
                end;
            }
            action(ActionFinish)
            {
                ApplicationArea = All;
                Caption = 'Finish';
                Image = Approve;
                Enabled = FinishEnabled;
                InFooterBar = true;
                ToolTip = 'Saves the setup and closes the guide.';

                trigger OnAction()
                begin
                    FinishSetup();
                end;
            }
        }
    }

    var
        Step: Integer;
        WelcomeVisible, NumberSeriesVisible, AlertsVisible, FinishVisible, BackEnabled, NextEnabled, FinishEnabled, CreateSampleData : Boolean;

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        Step := 1;
        SetControls();
    end;

    local procedure ChangeStep(Direction: Integer)
    begin
        Step += Direction;
        SetControls();
    end;

    local procedure SetControls()
    begin
        WelcomeVisible := Step = 1;
        NumberSeriesVisible := Step = 2;
        AlertsVisible := Step = 3;
        FinishVisible := Step = 4;

        BackEnabled := Step > 1;
        NextEnabled := Step < 4;
        FinishEnabled := Step = 4;
    end;

    local procedure FinishSetup()
    var
        GuidedExperience: Codeunit "Guided Experience";
        AssetDemoData: Codeunit "Asset Demo Data";
    begin
        Rec.TestField("Asset Request Nos.");
        Rec.Modify();

        GuidedExperience.CompleteAssistedSetup(ObjectType::Page, Page::"Asset Setup Wizard");

        if CreateSampleData then
            AssetDemoData.CreateDemoData();

        CurrPage.Close();
    end;
}