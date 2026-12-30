codeunit 50052 "Asset Request Management"
{
    procedure SendForApproval(var AssetRequestHeader: Record "Asset Request Header")
    var
        AssetNotificationManagement: Codeunit "Asset Notification Management";
        StageApproval: Codeunit "Asset Stage Approval";
    begin
        AssetRequestHeader.TestField("No.");
        AssetRequestHeader.TestField("Employee No.");

        if AssetRequestHeader.Status <> AssetRequestHeader.Status::Open then
            Error('Asset request %1 must have open status before it can be sent for approval.',
                AssetRequestHeader."No.");

        if StageApproval.IsEnabled() then
            StageApproval.Submit(AssetRequestHeader)
        else
            AssetRequestHeader.OnSendAssetRequestForApproval(AssetRequestHeader);

        AssetNotificationManagement.Notify(
            AssetRequestHeader."Requested By",
            StrSubstNo('Your asset request %1 has been sent for approval.', AssetRequestHeader."No."), AssetRequestHeader."No.");
    end;
}