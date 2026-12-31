codeunit 50078 "Asset Migration Management"
{
    // Columns: Legacy Ref., Description, Category Code, Sub Category Code, Brand Code, Model No., Serial No., Asset Tag No., Employee No., Assigned Date. Row 1 is the header.
    procedure Import()
    var
        Buffer: Record "Excel Buffer" temporary;
        Line: Record "Asset Migration Line";
        InStr: InStream;
        FileName, SheetName : Text;
        LegacyRef: Code[30];
        RowNo, LastRow : Integer;
        Exists: Boolean;
    begin
        if not UploadIntoStream('Select the migration file', '', 'Excel (*.xlsx)|*.xlsx', FileName, InStr) then
            exit;
        SheetName := Buffer.SelectSheetsNameStream(InStr);
        if SheetName = '' then
            exit;
        Buffer.OpenBookStream(InStr, SheetName);
        Buffer.ReadSheet();
        if not Buffer.FindLast() then
            exit;
        LastRow := Buffer."Row No.";

        for RowNo := 2 to LastRow do begin
            LegacyRef := CopyStr(GetCell(Buffer, RowNo, 1), 1, MaxStrLen(LegacyRef));
            if LegacyRef <> '' then begin
                Exists := Line.Get(LegacyRef);
                // Rows that already created an asset are never overwritten.
                if not Exists or (Line."Asset No." = '') then begin
                    Line.Init();
                    Line."Legacy Ref." := LegacyRef;
                    Line."Description" := CopyStr(GetCell(Buffer, RowNo, 2), 1, MaxStrLen(Line."Description"));
                    Line."Category Code" := CopyStr(GetCell(Buffer, RowNo, 3), 1, MaxStrLen(Line."Category Code"));
                    Line."Sub Category Code" := CopyStr(GetCell(Buffer, RowNo, 4), 1, MaxStrLen(Line."Sub Category Code"));
                    Line."Brand Code" := CopyStr(GetCell(Buffer, RowNo, 5), 1, MaxStrLen(Line."Brand Code"));
                    Line."Model No." := CopyStr(GetCell(Buffer, RowNo, 6), 1, MaxStrLen(Line."Model No."));
                    Line."Serial No." := CopyStr(GetCell(Buffer, RowNo, 7), 1, MaxStrLen(Line."Serial No."));
                    Line."Asset Tag No." := CopyStr(GetCell(Buffer, RowNo, 8), 1, MaxStrLen(Line."Asset Tag No."));
                    Line."Employee No." := CopyStr(GetCell(Buffer, RowNo, 9), 1, MaxStrLen(Line."Employee No."));
                    Line."Assigned Date" := GetDate(Buffer, RowNo, 10);
                    Line."Error Text" := '';
                    if Exists then
                        Line.Modify()
                    else
                        Line.Insert();
                end;
            end;
        end;
    end;

    procedure ValidateAll()
    var
        Line: Record "Asset Migration Line";
    begin
        Line.SetRange("Asset No.", '');
        if Line.FindSet(true) then
            repeat
                Line."Error Text" := CopyStr(GetError(Line), 1, MaxStrLen(Line."Error Text"));
                Line.Modify();
            until Line.Next() = 0;
    end;

    procedure CreateAll()
    var
        Line: Record "Asset Migration Line";
        Created: Integer;
    begin
        Line.SetRange("Asset No.", '');
        if Line.FindSet(true) then
            repeat
                if GetError(Line) = '' then begin
                    CreateOne(Line);
                    Created += 1;
                end;
            until Line.Next() = 0;
        ValidateAll();
        Message('%1 asset(s) created. Check the Error Text on any remaining lines.', Created);
    end;

    local procedure GetError(Line: Record "Asset Migration Line"): Text
    var
        Category: Record "Asset Category";
        SubCategory: Record "Asset Sub Category";
        Brand: Record "Asset Brand";
        Employee: Record Employee;
        FixedAsset: Record "Fixed Asset";
        Other: Record "Asset Migration Line";
    begin
        if Line.Description = '' then
            exit('Description is missing.');
        if Line."Serial No." = '' then
            exit('Serial No. is missing.');
        if (Line."Category Code" <> '') and not Category.Get(Line."Category Code") then
            exit('Category does not exist.');
        if (Line."Sub Category Code" <> '') and not SubCategory.Get(Line."Sub Category Code") then
            exit('Sub category does not exist.');
        if (Line."Brand Code" <> '') and not Brand.Get(Line."Brand Code") then
            exit('Brand does not exist.');

        FixedAsset.SetRange("Serial No.", Line."Serial No.");
        if not FixedAsset.IsEmpty() then
            exit('Serial No. already belongs to an asset.');
        Other.SetRange("Serial No.", Line."Serial No.");
        Other.SetRange("Asset No.", '');
        if Other.Count() > 1 then
            exit('Serial No. is repeated in the file.');

        if Line."Employee No." <> '' then begin
            if not Employee.Get(Line."Employee No.") then
                exit('Employee does not exist.');
            if Employee.Status <> Employee.Status::Active then
                exit('Employee is not active.');
        end;
        exit('');
    end;

    local procedure CreateOne(var Line: Record "Asset Migration Line")
    var
        FixedAsset: Record "Fixed Asset";
        Assignment: Record "Asset Assignment";
    begin
        FixedAsset.Init();
        FixedAsset."No." := '';
        FixedAsset.Insert(true);
        FixedAsset.Validate(Description, Line.Description);
        FixedAsset.Validate("Asset Category Code", Line."Category Code");
        FixedAsset.Validate("Asset Sub Category Code", Line."Sub Category Code");
        FixedAsset.Validate("Brand Code", Line."Brand Code");
        FixedAsset.Validate("Model No.", Line."Model No.");
        FixedAsset.Validate("Serial No.", Line."Serial No.");
        FixedAsset.Validate("Asset Tag No.", Line."Asset Tag No.");
        FixedAsset."Asset Status" := FixedAsset."Asset Status"::Available;

        // Opening custody for assets already held by an employee.
        if Line."Employee No." <> '' then begin
            Assignment.Init();
            Assignment."No." := '';
            Assignment."Asset No." := FixedAsset."No.";
            Assignment."Employee No." := Line."Employee No.";
            Assignment."Assignment Date" := Line."Assigned Date";
            Assignment.Insert(true);
            Assignment.Active := true;
            Assignment.Modify(true);
            FixedAsset."Asset Status" := FixedAsset."Asset Status"::Assigned;
            FixedAsset."Responsible Employee" := Line."Employee No.";
        end;
        FixedAsset.Modify(true);

        Line."Asset No." := FixedAsset."No.";
        Line."Error Text" := '';
        Line.Modify();
    end;

    local procedure GetCell(var Buffer: Record "Excel Buffer" temporary; RowNo: Integer; ColNo: Integer): Text
    begin
        if Buffer.Get(RowNo, ColNo) then
            exit(DelChr(Buffer."Cell Value as Text", '<>', ' '));
        exit('');
    end;

    local procedure GetDate(var Buffer: Record "Excel Buffer" temporary; RowNo: Integer; ColNo: Integer): Date
    var
        CellText: Text;
        Result: Date;
    begin
        CellText := GetCell(Buffer, RowNo, ColNo);
        if CellText = '' then
            exit(0D);
        if not Evaluate(Result, CellText) then
            Error('Row %1: "%2" is not a valid date.', RowNo, CellText);
        exit(Result);
    end;
}