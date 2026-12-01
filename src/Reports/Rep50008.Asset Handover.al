report 50008 "Asset Handover"
{
    ApplicationArea = All;
    Caption = 'Asset Handover';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Excel;
    ExcelLayout = 'src\Report Layouts\AssetHandoverReport.xlsx';

    dataset
    {
        dataitem(AssetAssignment; "Asset Assignment")
        {
            column(AssignmentNo; "No.") { }
            column(AssetNo; "Asset No.") { }
            column(AssetDescription; AssetDescription) { }
            column(EmployeeNo; "Employee No.") { }
            column(EmployeeName; EmployeeName) { }
            column(AssignmentDate; Format("Assignment Date")) { }
            column(ExpectedReturnDate; Format("Expected Return Date")) { }
            column(AssignedBy; "Assigned By") { }
            column(SerialNo; SerialNo) { }
            column(AssetTagNo; AssetTagNo) { }
            column(BrandCode; BrandCode) { }
            column(ModelNo; ModelNo) { }
            column(CompanyName; CompanyProperty.DisplayName()) { }
            column(AcknowledgedStatus; Format(Acknowledged)) { }
            column(AcknowledgedDate; Format("Acknowledged Date")) { }
            column(Accessories; Accessories) { }

            trigger OnAfterGetRecord()
            var
                FixedAsset: Record "Fixed Asset";
            begin
                EmployeeName := GetEmployeeName("Employee No.");
                Clear(SerialNo);
                Clear(AssetTagNo);
                Clear(BrandCode);
                Clear(ModelNo);

                AssetDescription := '';
                Accessories := GetAccessories("No.");

                if FixedAsset.Get("Asset No.") then begin
                    AssetDescription := FixedAsset.Description;
                    SerialNo := FixedAsset."Serial No.";
                    AssetTagNo := FixedAsset."Asset Tag No.";
                    BrandCode := FixedAsset."Brand Code";
                    ModelNo := FixedAsset."Model No.";
                end;
            end;
        }
    }
    var
        EmployeeName, AssetDescription, SerialNo, AssetTagNo, BrandCode, ModelNo, Accessories : Text;

    local procedure GetEmployeeName(EmployeeNo: Code[20]): Text
    var
        Employee: Record Employee;
    begin
        if Employee.Get(EmployeeNo) then
            exit(Employee.FullName());
    end;

    local procedure GetAccessories(AssignmentNo: Code[20]): Text
    var
        Accessory: Record "Asset Assignment Accessory";
        Result: Text;
    begin
        Accessory.SetRange("Assignment No.", AssignmentNo);
        if Accessory.FindSet() then
            repeat
                if Result <> '' then
                    Result += ', ';
                Result += StrSubstNo('%1 x %2', Accessory.Quantity, Accessory.Description);
            until Accessory.Next() = 0;

        exit(Result);
    end;
}