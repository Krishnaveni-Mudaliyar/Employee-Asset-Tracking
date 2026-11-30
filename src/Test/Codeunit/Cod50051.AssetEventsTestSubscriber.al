codeunit 50051 "Asset Events Test Subscriber"
{
    EventSubscriberInstance = Manual;

    var
        AfterAssignCalled: Boolean;
        SkipAssign: Boolean;

    procedure SetSkipAssign(NewSkipAssign: Boolean)
    begin
        SkipAssign := NewSkipAssign;
    end;

    procedure WasAfterAssignCalled(): Boolean
    begin
        exit(AfterAssignCalled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Asset Events", 'OnBeforeAssignAsset', '', false, false)]
    local procedure HandleBeforeAssign(var AssetRequestLine: Record "Asset Request Line"; AssetNo: Code[20]; var IsHandled: Boolean)
    begin
        if SkipAssign then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Asset Events", 'OnAfterAssignAsset', '', false, false)]
    local procedure HandleAfterAssign(var AssetAssignment: Record "Asset Assignment"; var FixedAsset: Record "Fixed Asset")
    begin
        AfterAssignCalled := true;
    end;
}