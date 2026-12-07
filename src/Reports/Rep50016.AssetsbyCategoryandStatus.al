report 50016 "Assets by Category and Status"
{
    ApplicationArea = All;
    Caption = 'Assets by Category and Status';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Excel;
    ExcelLayout = 'src\Report Layouts\AssetsByCategoryReport.xlsx';

    dataset
    {
        dataitem(CategoryLoop; Integer)
        {
            column(CategoryCode; CurrentCategoryCode) { }
            column(CategoryDescription; CurrentCategoryDescription) { }
            column(AvailableCount; AvailableCount) { }
            column(AssignedCount; AssignedCount) { }
            column(MaintenanceCount; MaintenanceCount) { }
            column(DisposedCount; DisposedCount) { }
            column(LostCount; LostCount) { }
            column(OtherCount; OtherCount) { }
            column(TotalAssets; TotalAssets) { }
            column(TotalPurchaseCost; TotalPurchaseCost) { }
            column(InUsePercent; InUsePercent) { }

            trigger OnPreDataItem()
            var
                AssetCategory: Record "Asset Category";
            begin
                Clear(CategoryCodes);

                if AssetCategory.FindSet() then
                    repeat
                        CategoryCodes.Add(AssetCategory.Code);
                    until AssetCategory.Next() = 0;

                // Last row: assets that have no category at all
                CategoryCodes.Add('');

                SetRange(Number, 1, CategoryCodes.Count());
            end;

            trigger OnAfterGetRecord()
            var
                AssetCategory: Record "Asset Category";
                FixedAsset: Record "Fixed Asset";
                InUseBase: Integer;
            begin
                CurrentCategoryCode := CategoryCodes.Get(Number);

                CurrentCategoryDescription := '(No category)';
                if CurrentCategoryCode <> '' then
                    if AssetCategory.Get(CurrentCategoryCode) then
                        CurrentCategoryDescription := AssetCategory.Description;

                FixedAsset.SetRange("Asset Category Code", CurrentCategoryCode);
                TotalAssets := FixedAsset.Count();
                if TotalAssets = 0 then
                    CurrReport.Skip();

                FixedAsset.CalcSums("Purchase Cost");
                TotalPurchaseCost := FixedAsset."Purchase Cost";

                FixedAsset.SetRange("Asset Status", FixedAsset."Asset Status"::Available);
                AvailableCount := FixedAsset.Count();

                FixedAsset.SetRange("Asset Status", FixedAsset."Asset Status"::Assigned);
                AssignedCount := FixedAsset.Count();

                FixedAsset.SetRange("Asset Status", FixedAsset."Asset Status"::"Under Maintenance");
                MaintenanceCount := FixedAsset.Count();

                FixedAsset.SetRange("Asset Status", FixedAsset."Asset Status"::Disposed);
                DisposedCount := FixedAsset.Count();

                FixedAsset.SetRange("Asset Status", FixedAsset."Asset Status"::Lost);
                LostCount := FixedAsset.Count();

                OtherCount := TotalAssets - AvailableCount - AssignedCount - MaintenanceCount - DisposedCount - LostCount;

                InUseBase := TotalAssets - DisposedCount - LostCount;
                if InUseBase > 0 then
                    InUsePercent := Round(AssignedCount / InUseBase * 100, 0.1)
                else
                    InUsePercent := 0;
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
        CategoryCodes: List of [Code[20]];
        CurrentCategoryCode: Code[20];
        CurrentCategoryDescription: Text;
        AvailableCount, AssignedCount, MaintenanceCount, DisposedCount, LostCount, OtherCount, TotalAssets : Integer;
        TotalPurchaseCost, InUsePercent : Decimal;
}