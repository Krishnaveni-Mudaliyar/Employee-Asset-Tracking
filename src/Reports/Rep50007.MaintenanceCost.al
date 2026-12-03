report 50007 "Maintenance Cost"
{
    ApplicationArea = All;
    Caption = 'Maintenance Cost';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Excel;
    ExcelLayout = 'src\Report Layouts\MaintenanceCostReport.xlsx';

    dataset
    {
        dataitem(AssetMaintenance; "Asset Maintenance")
        {
            RequestFilterFields = "Start Date", "Asset No.", "Vendor No.", Completed;

            column(MaintenanceNo; "No.") { }
            column(AssetNo; "Asset No.") { }
            column(AssetDescription; AssetDescription) { }
            column(CategoryCode; CategoryCode) { }
            column(VendorNo; "Vendor No.") { }
            column(VendorName; VendorName) { }
            column(StartDate; Format("Start Date")) { }
            column(EndDate; Format("End Date")) { }
            column(DaysInMaintenance; DaysInMaintenance) { }
            column(Cost; Cost) { }
            column(MaintenanceStatus; MaintenanceStatus) { }
            column(Description; Description) { }

            trigger OnAfterGetRecord()
            var
                FixedAsset: Record "Fixed Asset";
                Vendor: Record Vendor;
            begin
                AssetDescription := '';
                CategoryCode := '';
                if FixedAsset.Get("Asset No.") then begin
                    AssetDescription := FixedAsset.Description;
                    CategoryCode := FixedAsset."Asset Category Code";
                end;

                VendorName := '';
                if "Vendor No." <> '' then
                    if Vendor.Get("Vendor No.") then
                        VendorName := Vendor.Name;

                if Completed then begin
                    MaintenanceStatus := 'Completed';
                    DaysInMaintenance := "End Date" - "Start Date";
                end else begin
                    MaintenanceStatus := 'In progress';
                    DaysInMaintenance := Today() - "Start Date";
                end;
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
        AssetDescription, VendorName, MaintenanceStatus : Text;
        CategoryCode: Code[20];
        DaysInMaintenance: Integer;
}