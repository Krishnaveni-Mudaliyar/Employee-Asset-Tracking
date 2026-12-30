permissionset 50052 "AST-USER"
{
    Assignable = true;
    Caption = 'Asset Tracking - Employee Self-Service';

    Permissions =
        // Master data — read only, employees don't manage categories/brands/setup
        tabledata "Asset Setup" = R,
        tabledata "Asset Category" = R,
        tabledata "Asset Sub Category" = R,
        tabledata "Asset Brand" = R,
        tabledata "Fixed Asset" = R,
        tabledata "Employee" = R,
        table "Asset Approval Stage" = X,
        tabledata "Asset Approval Stage" = R,
        table "Asset Approval Entry" = X,
        tabledata "Asset Approval Entry" = RIM,
        table "Asset Approval Delegation" = X,
        tabledata "Asset Approval Delegation" = R,
        table "Asset Approval Stage" = X,

        // Own requests — full rights to create/edit/send/cancel their own requests
        tabledata "Asset Request Header" = RIMD,
        tabledata "Asset Request Line" = RIMD,

        // Assignment/return/transfer/maintenance/disposal history — read only;
        // the actual state-changing actions (Assign/Return/Transfer/Send to
        // Maintenance/Dispose) are intended for AST-ADMIN, not self-service.
        tabledata "Asset Assignment" = R,
        tabledata "Asset Return" = R,
        tabledata "Asset Transfer" = R,
        tabledata "Asset Maintenance" = R,
        tabledata "Asset Disposal" = R,
        tabledata "Asset Notification" = RIMD,
        tabledata "Asset Cue" = RIMD,
        tabledata "Asset Approval Stage" = R,
        table "Asset Approval Entry" = X,
        tabledata "Asset Approval Entry" = RIM,

        // Codeunits needed to send/cancel their own approval request
        codeunit "Asset Setup Management" = X,
        codeunit "Asset Request Management" = X,
        codeunit "Asset Request Workflow Respons" = X,
        codeunit "Asset Request Approval Mgmt." = X,
        codeunit "Asset Request Workflow Events" = X,
        codeunit "Asset Request Approval Events" = X,
        codeunit "Asset Notification Management" = X,
        codeunit "Asset Stage Approval" = X,
        codeunit "Asset Approval Escalation Job" = X,
        codeunit "Asset Stage Approval" = X,

        // Pages
        page "Asset Request Card" = X,
        page "Asset Request Subpage" = X,
        page "Asset Request List" = X,
        page "Asset Assignment List" = X,
        page "Asset Assignment Hist. FactBox" = X,
        page "Employee Active Asset Assign" = X,
        page "Asset Notifications" = X,
        page "Asset Activities" = X,
        page "Asset Headline" = X,
        page "Asset Category List" = X,
        page "Asset Sub Category List" = X,
        page "Asset Status Chart" = X,
        page "Asset Assignment Card" = X,
        page "Asset Accessories Subpage" = X,
        page "Asset Assignment Chart" = X,
        page "Asset Approval Entries" = X,
        page "Asset Approval Delegations" = X,
        page "Asset Approval Entries" = X,
        page "Asset Role Center" = X;
}