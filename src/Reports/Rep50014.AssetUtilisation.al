report 50014 "Asset Utilisation"
{
    ApplicationArea = All;
    Caption = 'Asset Utilisation';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Excel;
    ExcelLayout = 'src\Report Layouts\AssetUtilisationReport.xlsx';

    dataset
    {
        dataitem(FixedAsset; "Fixed Asset")
        {
            RequestFilterFields = "No.", "Asset Category Code", "Brand Code";

            column(AssetNo; "No.") { }
            column(AssetDescription; Description) { }
            column(CategoryCode; "Asset Category Code") { }
            column(BrandCode; "Brand Code") { }
            column(AssetStatus; Format("Asset Status")) { }
            column(PeriodStart; Format(StartDate)) { }
            column(PeriodEnd; Format(EndDate)) { }
            column(DaysInPeriod; DaysInPeriod) { }
            column(DaysAssigned; DaysAssigned) { }
            column(IdleDays; IdleDays) { }
            column(UtilisationPercent; UtilisationPercent) { }
            column(AssignmentCount; AssignmentCount) { }

            trigger OnPreDataItem()
            begin
                if (StartDate = 0D) or (EndDate = 0D) then
                    Error('Enter both a start date and an end date.');

                if StartDate > EndDate then
                    Error('The start date cannot be after the end date.');

                SetRange(Blocked, false);
            end;

            trigger OnAfterGetRecord()
            var
                AssetAssignment: Record "Asset Assignment";
                EffectiveStart: Date;
                AssignmentEnd: Date;
                OverlapStart: Date;
                OverlapEnd: Date;
            begin
                DaysAssigned := 0;
                AssignmentCount := 0;

                EffectiveStart := StartDate;
                if "Purchase Date" > EffectiveStart then
                    EffectiveStart := "Purchase Date";

                DaysInPeriod := EndDate - EffectiveStart + 1;
                if DaysInPeriod <= 0 then
                    CurrReport.Skip();

                AssetAssignment.SetRange("Asset No.", "No.");
                AssetAssignment.SetFilter("Assignment Date", '..%1', EndDate);
                if AssetAssignment.FindSet() then
                    repeat
                        AssignmentEnd := GetAssignmentEnd(AssetAssignment, EndDate);

                        OverlapStart := AssetAssignment."Assignment Date";
                        if OverlapStart < EffectiveStart then
                            OverlapStart := EffectiveStart;

                        OverlapEnd := AssignmentEnd;
                        if OverlapEnd > EndDate then
                            OverlapEnd := EndDate;

                        if OverlapEnd >= OverlapStart then begin
                            DaysAssigned += OverlapEnd - OverlapStart + 1;
                            AssignmentCount += 1;
                        end;
                    until AssetAssignment.Next() = 0;

                if DaysAssigned > DaysInPeriod then
                    DaysAssigned := DaysInPeriod;

                IdleDays := DaysInPeriod - DaysAssigned;
                UtilisationPercent := Round(DaysAssigned / DaysInPeriod * 100, 0.1);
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
                    Caption = 'Period';

                    field(StartDateField; StartDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Start Date';
                        ToolTip = 'Specifies the first day of the period to measure.';
                    }
                    field(EndDateField; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'End Date';
                        ToolTip = 'Specifies the last day of the period to measure.';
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
        EndDate := Today();
        StartDate := CalcDate('<-90D>', Today());
    end;

    var
        StartDate, EndDate : Date;
        DaysInPeriod, DaysAssigned, IdleDays, AssignmentCount : Integer;
        UtilisationPercent: Decimal;

    local procedure GetAssignmentEnd(AssetAssignment: Record "Asset Assignment"; PeriodEnd: Date): Date
    var
        AssetReturn: Record "Asset Return";
    begin
        if AssetAssignment.Active then
            exit(PeriodEnd);

        AssetReturn.SetRange("Asset No.", AssetAssignment."Asset No.");
        AssetReturn.SetRange("Employee No.", AssetAssignment."Employee No.");
        AssetReturn.SetFilter("Return Date", '>=%1', AssetAssignment."Assignment Date");
        if AssetReturn.FindFirst() then
            exit(AssetReturn."Return Date");

        exit(AssetAssignment."Assignment Date");
    end;
}