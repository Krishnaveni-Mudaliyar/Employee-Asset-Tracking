codeunit 50079 "Asset Location Security"
{
    // A user with no rows in Asset User Location is not restricted.
    procedure GetFilter(): Text
    var
        UserLocation: Record "Asset User Location";
        Result: Text;
    begin
        UserLocation.SetRange("User ID", UserId());
        if UserLocation.FindSet() then
            repeat
                if Result <> '' then
                    Result += '|';
                Result += ''''' + UserLocation."FA Location Code" + ''''';
            until UserLocation.Next() = 0;
        exit(Result);
    end;

    procedure CheckLocation(LocationCode: Code[10])
    var
        UserLocation: Record "Asset User Location";
    begin
        UserLocation.SetRange("User ID", UserId());
        if UserLocation.IsEmpty() then
            exit;
        UserLocation.SetRange("FA Location Code", LocationCode);
        if UserLocation.IsEmpty() then
            Error('You do not have access to assets at location "%1".', LocationCode);
    end;

    // Covers assign, transfer, return and other changes to an asset.
    [EventSubscriber(ObjectType::Table, Database::"Fixed Asset", 'OnBeforeModifyEvent', '', false, false)]
    local procedure CheckOnModify(var Rec: Record "Fixed Asset"; RunTrigger: Boolean)
    var
        Stored: Record "Fixed Asset";
    begin
        if Rec.IsTemporary() or not RunTrigger then
            exit;
        if Stored.Get(Rec."No.") then
            if Stored."FA Location Code" <> '' then
                CheckLocation(Stored."FA Location Code");
    end;
}