codeunit 50052 "Asset Request Management"
{
    procedure SendForApproval(var AssetRequestHeader: Record "Asset Request Header")
    var
        AssetRequestLine: Record "Asset Request Line";
        AssetNotificationManagement: Codeunit "Asset Notification Management";

    begin
        AssetRequestHeader.TestField("No.");
        AssetRequestHeader.TestField("Employee No.");
        AssetRequestHeader.TestField(Reason);

        if AssetRequestHeader.Status <> AssetRequestHeader.Status::Open then
            Error('Asset request %1 must have open status before it can be sent for approval.',
                AssetRequestHeader."No.");

        AssetRequestLine.SetRange("Document No.", AssetRequestHeader."No.");
        if AssetRequestLine.IsEmpty() then
            Error('Add at least one asset request line before sending request %1 for approval.',
                AssetRequestHeader."No.");

        AssetRequestHeader.OnSendAssetRequestForApproval(AssetRequestHeader);

        AssetNotificationManagement.Notify(
            AssetRequestHeader."Requested By",
            StrSubstNo('Your asset request %1 has been sent for approval.', AssetRequestHeader."No."), AssetRequestHeader."No.");
    end;
}