page 50044 "Asset Assignment Chart"
{
    Caption = 'Assignment per Month';
    PageType = CardPart;
    SourceTable = "Business Chart Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            usercontrol(AssignmentChart; BusinessChart)
            {
                ApplicationArea = All;

                trigger AddInReady()
                begin
                    IsChartReady := true;
                    UpdateChart();
                end;

                trigger Refresh()
                begin
                    if IsChartReady then
                        UpdateChart();
                end;

                trigger DataPointClicked(Point: JsonObject)
                begin

                end;

                trigger DataPointDoubleClicked(Point: JsonObject)
                begin

                end;
            }
        }
    }
    var
        IsChartReady: Boolean;

    local procedure UpdateChart()
    var
        AssetAssignment: Record "Asset Assignment";
        MonthStart, MonthEnd : Date;
        Int: Integer;

    begin
        Rec.Initialize();
        Rec.AddMeasure('Assignments', 1, Rec."Data Type"::Integer, Rec."Chart Type"::Column);
        Rec.SetXAxis('Month', Rec."Data Type"::String);

        for Int := 5 downto 0 do begin
            MonthStart := CalcDate('<-CM>', Today());
            if Int > 0 then
                MonthStart := CalcDate(StrSubstNo('<-%1M>', Int), MonthStart);
            MonthEnd := CalcDate('<-CM>', MonthStart);

            AssetAssignment.SetRange("Assignment Date", MonthStart, MonthEnd);
            Rec.AddColumn(Format(MonthStart, 0, '<Month Text,3><Year4>'));
            Rec.SetValueByIndex(0, 5 - Int, AssetAssignment.Count());
        end;

        Rec.UpdateChart(CurrPage.AssignmentChart);
    end;
}