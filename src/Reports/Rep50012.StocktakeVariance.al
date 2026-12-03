report 50012 "Stocktake Variance"
{
    ApplicationArea = All;
    Caption = 'Stocktake Variance';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Excel;
    ExcelLayout = 'src\Report Layouts\StocktakeVarianceReport.xlsx';

    dataset
    {
        dataitem(AssetStocktakeLine; "Asset Stocktake Line")
        {
            RequestFilterFields = "Document No.", Result;

            column(StocktakeNo; "Document No.") { }
            column(StocktakeDescription; StocktakeDescription) { }
            column(StocktakeStatus; StocktakeStatus) { }
            column(CompletedDate; CompletedDateText) { }
            column(AssetNo; "Asset No.") { }
            column(AssetDescription; Description) { }
            column(ExpectedEmployeeNo; "Expected Employee No.") { }
            column(ExpectedEmployeeName; ExpectedEmployeeName) { }
            column(ExpectedLocation; "Expected Location Code") { }
            column(CountedLocation; "Counted Location Code") { }
            column(Result; Format(Result)) { }
            column(Remarks; Remarks) { }

            trigger OnPreDataItem()
            begin
                if VariancesOnly then
                    SetFilter(Result, '%1|%2', Result::Missing, Result::Mismatch);
            end;

            trigger OnAfterGetRecord()
            var
                StocktakeHeader: Record "Asset Stocktake Header";
                Employee: Record Employee;
            begin
                StocktakeDescription := '';
                StocktakeStatus := '';
                CompletedDateText := '';

                if StocktakeHeader.Get("Document No.") then begin
                    StocktakeDescription := StocktakeHeader.Description;
                    if StocktakeHeader.Completed then begin
                        StocktakeStatus := 'Completed';
                        CompletedDateText := Format(StocktakeHeader."Completed Date");
                    end else
                        StocktakeStatus := 'In progress';
                end;

                ExpectedEmployeeName := '';
                if "Expected Employee No." <> '' then
                    if Employee.Get("Expected Employee No.") then
                        ExpectedEmployeeName := Employee.FullName();
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(VariancesOnlyField; VariancesOnly)
                    {
                        ApplicationArea = All;
                        Caption = 'Show variances only';
                        ToolTip = 'Specifies whether only missing and mismatched assets are listed. Turn it off to list every counted line.';
                    }
                }
            }
        }
        actions
        {
            area(Processing) { }
        }
    }
    trigger OnInitReport()
    begin
        VariancesOnly := true;
    end;

    var
        VariancesOnly: Boolean;
        StocktakeDescription: Text;
        StocktakeStatus: Text;
        CompletedDateText: Text;
        ExpectedEmployeeName: Text;
}