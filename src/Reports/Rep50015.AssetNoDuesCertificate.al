report 50015 "Asset No Dues Certificate"
{
    ApplicationArea = All;
    Caption = 'Asset No Dues Certificate';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Excel;
    ExcelLayout = 'src\Report Layouts\NoDuesCertificateReport.xlsx';

    dataset
    {
        dataitem(ClearanceHeader; "Asset Clearance Header")
        {
            RequestFilterFields = "No.", "Employee No.", Status;

            column(ClearanceNo; "No.") { }
            column(EmployeeNo; "Employee No.") { }
            column(EmployeeName; "Employee Name") { }
            column(LastWorkingDate; Format("Last Working Date")) { }
            column(ClearanceStatus; Format(Status)) { }
            column(ClearedDate; Format("Cleared Date")) { }
            column(TotalAssets; TotalAssets) { }
            column(ReturnedCount; ReturnedCount) { }
            column(TransferredCount; TransferredCount) { }
            column(NotRecoveredCount; NotRecoveredCount) { }
            column(NoDuesStatus; NoDuesStatus) { }
            column(AssetsDetail; AssetsDetail) { }
            column(CompanyName; CompanyProperty.DisplayName()) { }

            trigger OnAfterGetRecord()
            var
                ClearanceLine: Record "Asset Clearance Line";
            begin
                TotalAssets := 0;
                ReturnedCount := 0;
                TransferredCount := 0;
                NotRecoveredCount := 0;
                AssetsDetail := '';

                ClearanceLine.SetRange("Clearance No.", "No.");
                if ClearanceLine.FindSet() then
                    repeat
                        TotalAssets += 1;

                        case ClearanceLine.Action of
                            ClearanceLine.Action::Return:
                                ReturnedCount += 1;
                            ClearanceLine.Action::Transfer:
                                TransferredCount += 1;
                            ClearanceLine.Action::"Not Recovered":
                                NotRecoveredCount += 1;
                        end;

                        if AssetsDetail <> '' then
                            AssetsDetail += '; ';
                        AssetsDetail += DescribeLine(ClearanceLine);
                    until ClearanceLine.Next() = 0;

                if Status <> Status::Cleared then
                    NoDuesStatus := 'CLEARANCE NOT COMPLETE'
                else
                    if NotRecoveredCount > 0 then
                        NoDuesStatus := 'DUES OUTSTANDING'
                    else
                        NoDuesStatus := 'NO DUES';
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
        TotalAssets, ReturnedCount, TransferredCount, NotRecoveredCount : Integer;
        NoDuesStatus, AssetsDetail : Text;

    local procedure DescribeLine(ClearanceLine: Record "Asset Clearance Line"): Text
    begin
        case ClearanceLine.Action of
            ClearanceLine.Action::Return:
                exit(StrSubstNo('%1 %2: returned (%3)', ClearanceLine."Asset No.", ClearanceLine.Description, ClearanceLine."Return Condition"));
            ClearanceLine.Action::Transfer:
                exit(StrSubstNo('%1 %2: transferred to %3', ClearanceLine."Asset No.", ClearanceLine.Description, ClearanceLine."Transfer To Employee No."));
            ClearanceLine.Action::"Not Recovered":
                exit(StrSubstNo('%1 %2: NOT RECOVERED - %3', ClearanceLine."Asset No.", ClearanceLine.Description, ClearanceLine.Remarks));
        end;

        exit(StrSubstNo('%1 %2: no action chosen', ClearanceLine."Asset No.", ClearanceLine.Description));
    end;
}