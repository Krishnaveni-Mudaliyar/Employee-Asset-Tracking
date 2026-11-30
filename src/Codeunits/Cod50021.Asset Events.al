codeunit 50021 "Asset Events"
{
    // Integration events for partner extensions. Before-events with IsHandled let a
    // partner replace the standard behaviour. After-events let them react to it.

    [IntegrationEvent(false, false)]
    procedure OnBeforeAssignAsset(var AssetRequestLine: Record "Asset Request Line"; AssetNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnAfterAssignAsset(var AssetAssignment: Record "Asset Assignment"; var FixedAsset: Record "Fixed Asset")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnBeforeReturnAsset(AssetNo: Code[20]; Condition: Enum "Asset Condition"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnAfterReturnAsset(var AssetReturn: Record "Asset Return"; var FixedAsset: Record "Fixed Asset")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnBeforeTransferAsset(AssetNo: Code[20]; ToEmployeeNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnAfterTransferAsset(var AssetTransfer: Record "Asset Transfer"; var FixedAsset: Record "Fixed Asset")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnAfterSendToMaintenance(var AssetMaintenance: Record "Asset Maintenance"; var FixedAsset: Record "Fixed Asset")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnAfterDisposeAsset(var AssetDisposal: Record "Asset Disposal"; var FixedAsset: Record "Fixed Asset")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnAfterClearanceCompleted(var ClearanceHeader: Record "Asset Clearance Header")
    begin
    end;
}