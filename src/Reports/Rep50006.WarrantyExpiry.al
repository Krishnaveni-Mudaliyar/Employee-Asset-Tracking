report 50006 "Warranty Expiry"
{
    ApplicationArea = All;
    Caption = 'Warranty Expiry';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Excel;
    ExcelLayout = 'src\Report Layouts\WarrantyExpiryReport.xlsx';

    dataset
    {
        dataitem(FixedAsset; "Fixed Asset")
        {
            RequestFilterFields = "No.", "Asset Category Code", "Brand Code";

            column(AssetNo; "No.") { }
            column(AssetDescription; Description) { }
            column(CategoryCode; "Asset Category Code") { }
            column(BrandCode; "Brand Code") { }
            column(ModelNo; "Model No.") { }
            column(SerialNo; "Serial No.") { }
            column(WarrantyStartDate; Format("Warranty Start Date")) { }
            column(WarrantyEndDate; Format("Warranty End Date")) { }
            column(DaysLeft; DaysLeft) { }
            column(WarrantyStatus; WarrantyStatus) { }
            column(HolderName; HolderName) { }
            column(AssetStatus; Format("Asset Status")) { }

            trigger OnPreDataItem()
            begin
                SetRange(Blocked, false);

                if IncludeExpired then
                    SetFilter("Warranty End Date", '<>%1&<=%2', 0D, Today() + DaysAhead)
                else
                    SetRange("Warranty End Date", Today(), Today() + DaysAhead);
            end;

            trigger OnAfterGetRecord()
            var
                Employee: Record Employee;
            begin
                DaysLeft := "Warranty End Date" - Today();

                if DaysLeft < 0 then
                    WarrantyStatus := 'Expired'
                else
                    if DaysLeft <= 30 then
                        WarrantyStatus := 'Ends within 30 days'
                    else
                        WarrantyStatus := 'Valid';

                HolderName := '';
                if "Responsible Employee" <> '' then
                    if Employee.Get("Responsible Employee") then
                        HolderName := Employee.FullName();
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

                    field(DaysAheadField; DaysAhead)
                    {
                        ApplicationArea = All;
                        Caption = 'Warranty ends within (days)';
                        MinValue = 0;
                        ToolTip = 'Specifies how many days ahead to look for warranties that are about to end.';
                    }
                    field(IncludeExpiredField; IncludeExpired)
                    {
                        ApplicationArea = All;
                        Caption = 'Include already expired';
                        ToolTip = 'Specifies whether assets whose warranty has already ended are included.';
                    }
                }
            }
        }
    }
    trigger OnInitReport()
    var
        AssetSetup: Record "Asset Setup";
    begin
        DaysAhead := 60;
        if AssetSetup.Get() then
            if AssetSetup."Warranty Alert Lead Days" > 0 then
                DaysAhead := AssetSetup."Warranty Alert Lead Days";
    end;

    var
        DaysAhead: Integer;
        IncludeExpired: Boolean;
        DaysLeft: Integer;
        WarrantyStatus: Text;
        HolderName: Text;
}