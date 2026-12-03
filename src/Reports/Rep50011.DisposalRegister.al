report 50011 "Disposal Register"
{
    ApplicationArea = All;
    Caption = 'Disposal Register';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Excel;
    ExcelLayout = 'src\Report Layouts\DisposalRegisterReport.xlsx';

    dataset
    {
        dataitem(AssetDisposal; "Asset Disposal")
        {
            RequestFilterFields = "Disposal Date", "Asset No.", "Disposed By";

            column(DisposalNo; "No.") { }
            column(AssetNo; "Asset No.") { }
            column(AssetDescription; AssetDescription) { }
            column(CategoryCode; CategoryCode) { }
            column(SerialNo; SerialNo) { }
            column(AssetTagNo; AssetTagNo) { }
            column(PurchaseDate; Format(PurchaseDate)) { }
            column(PurchaseCost; PurchaseCost) { }
            column(DisposalDate; Format("Disposal Date")) { }
            column(DaysInService; DaysInService) { }
            column(Reason; Reason) { }
            column(DisposedBy; "Disposed By") { }

            trigger OnAfterGetRecord()
            var
                FixedAsset: Record "Fixed Asset";
            begin
                AssetDescription := '';
                CategoryCode := '';
                SerialNo := '';
                AssetTagNo := '';
                PurchaseDate := 0D;
                PurchaseCost := 0;
                DaysInService := 0;

                if FixedAsset.Get("Asset No.") then begin
                    AssetDescription := FixedAsset.Description;
                    CategoryCode := FixedAsset."Asset Category Code";
                    SerialNo := FixedAsset."Serial No.";
                    AssetTagNo := FixedAsset."Asset Tag No.";
                    PurchaseDate := FixedAsset."Purchase Date";
                    PurchaseCost := FixedAsset."Purchase Cost";
                end;

                if (PurchaseDate <> 0D) and ("Disposal Date" <> 0D) then
                    DaysInService := "Disposal Date" - PurchaseDate;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName) { }
            }
        }
        actions
        {
            area(Processing) { }
        }
    }
    var
        AssetDescription, SerialNo, AssetTagNo : Text;
        CategoryCode: Code[20];
        PurchaseDate: Date;
        PurchaseCost: Decimal;
        DaysInService: Integer;
}