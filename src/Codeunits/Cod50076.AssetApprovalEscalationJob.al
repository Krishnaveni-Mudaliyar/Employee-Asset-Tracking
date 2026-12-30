codeunit 50076 "Asset Approval Escalation Job"
{
    trigger OnRun()
    var
        StageApproval: Codeunit "Asset Stage Approval";
    begin
        StageApproval.EscalateOverdue();
    end;
}