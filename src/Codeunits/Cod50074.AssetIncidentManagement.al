codeunit 50074 "Asset Incident Management"
{
    procedure ReportIncident(AssetNo: Code[20])
    var
        Incident: Record "Asset Incident";

    begin
        Incident.SetRange("Asset No.", AssetNo);
        Incident.SetRange(Status, Incident.Status::Open);
        if not Incident.FindFirst() then begin
            Incident.Init();
            Incident."No." := '';
            Incident."Asset No." := AssetNo;
            Incident."Incident Date" := WorkDate();
            Incident.Insert(true);
        end;
        Page.Run(Page::"Asset Incident Card", Incident);
    end;

    // Blocks the asset. Custody stays open until the incident is closed.
    procedure Confirm(var Incident: Record "Asset Incident")
    var
        Asset: Record "Fixed Asset";
        Assignment: Record "Asset Assignment";
        ReturnMgt: Codeunit "Asset Return Management";
    begin
        Incident.TestField(Status, Incident.Status::Open);
        Incident.TestField(Description);
        Incident.TestField("Incident Date");

        Assignment.SetRange("Asset No.", Incident."Asset No.");
        Assignment.SetRange(Active, true);
        if Assignment.FindLast() then
            Incident."Employee No." := Assignment."Employee No.";

        if Incident."Incident Type" = Incident."Incident Type"::Damage then begin
            ReturnMgt.SetExceptionStatus(Incident."Asset No.", Enum::"Asset Status"::Broken);
            Asset.Get(Incident."Asset No.");
            Asset."Asset Condition" := Asset."Asset Condition"::Damaged;
            Asset.Modify(true);
        end else
            ReturnMgt.SetExceptionStatus(Incident."Asset No.", Enum::"Asset Status"::Misplaced);

        Incident.Modify(true);
    end;

    procedure CloseIncident(var Incident: Record "Asset Incident")
    var
        Asset: Record "Fixed Asset";
        Assignment: Record "Asset Assignment";
        ReturnMgt: Codeunit "Asset Return Management";
    begin
        Incident.TestField(Status, Incident.Status::Open);
        Incident.TestField(Resolution);
        if Incident.Outcome = Incident.Outcome::" " then
            Error('Select an outcome before closing incident %1.', Incident."No.");

        Asset.Get(Incident."Asset No.");
        if not (Asset."Asset Status" in [Asset."Asset Status"::Misplaced, Asset."Asset Status"::Broken]) then
            Error('Confirm incident %1 first, or check the status of asset %2.', Incident."No.", Asset."No.");

        case Incident.Outcome of
            Incident.Outcome::Recovered:
                begin
                    ReturnMgt.ClearExceptionStatus(Asset."No.");
                    Asset.Get(Asset."No.");
                    if Asset."Asset Condition" = Asset."Asset Condition"::Damaged then begin
                        Asset."Asset Condition" := Asset."Asset Condition"::Good;
                        Asset.Modify(true);
                    end;
                end;
            Incident.Outcome::"Confirmed Lost":
                begin
                    Assignment.SetRange("Asset No.", Asset."No.");
                    Assignment.SetRange(Active, true);
                    if not Assignment.IsEmpty() then
                        ReturnMgt.ReturnAsset(Asset."No.", Enum::"Asset Condition"::Lost, Incident.Resolution)
                    else begin
                        Asset."Asset Status" := Asset."Asset Status"::Lost;
                        Asset."Asset Condition" := Asset."Asset Condition"::Lost;
                        Asset.Modify(true);
                    end;
                end;
            Incident.Outcome::"Not Repairable":
                begin
                    Asset."Asset Condition" := Asset."Asset Condition"::"Beyond Repair";
                    Asset.Modify(true);
                end;
        end;

        Incident.Status := Incident.Status::Closed;
        Incident."Closed Date" := WorkDate();
        Incident.Modify(true);
    end;
}