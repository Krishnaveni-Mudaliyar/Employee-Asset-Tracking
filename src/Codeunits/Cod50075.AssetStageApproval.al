codeunit 50075 "Asset Stage Approval"
{
    procedure IsEnabled(): Boolean
    var
        AssetSetup: Record "Asset Setup";
    begin
        if not AssetSetup.Get() then
            exit(false);
        exit(AssetSetup."Use Approval Stages");
    end;

    // Copies the stages to the request, so later setup changes do not affect it.
    procedure Submit(var Header: Record "Asset Request Header")
    var
        Stage: Record "Asset Approval Stage";
        Entry: Record "Asset Approval Entry";

    begin
        Stage.SetRange("Department Code", Header."Department Code");
        if Stage.IsEmpty() then
            Stage.SetRange("Department Code", '');

        if not Stage.FindSet() then
            Error('No approval stages are set up for department %1.', Header."Department Code");

        repeat
            if Stage."Approver ID" = Header."Requested By"
            then
                Error('%1 raised this request and cannot also approve it.', Stage."Approver ID");

            Entry.Init();
            Entry."Entry No." := 0;
            Entry."Document No." := Header."No.";
            Entry."Stage No." := Stage."Stage No.";
            Entry."Approver ID" := Stage."Approver ID";
            Entry.Status := Entry.Status::Waiting;
            Entry."Escalate After Days" := Stage."Escalate After Days";
            Entry."Escalate To" := Stage."Escalate To";
            Entry.Insert(true);
        until Stage.Next() = 0;

        Header.Status := Header.Status::"Pending Approval";
        Header.Modify(true);
        OpenNextStage(Header);
    end;

    procedure Approve(var Entry: Record "Asset Approval Entry")
    var
        Header: Record "Asset Request Header";
        Pending: Record "Asset Approval Entry";

    begin
        SetDecision(Entry, Entry.Status::Approved);
        Pending.SetRange("Document No.", Entry."Document No.");
        Pending.SetRange(Status, Pending.Status::Open);

        if not Pending.IsEmpty() then
            exit;

        Header.Get(Entry."Document No.");
        OpenNextStage(Header);
    end;

    procedure Reject(var Entry: Record "Asset Approval Entry")
    var
        Header: Record "Asset Request Header";

    begin
        Entry.TestField(Comment);
        SetDecision(Entry, Entry.Status::Rejected);
        CloseRemaining(Entry."Document No.");
        Header.Get(Entry."Document No.");
        Header.Status := Header.Status::Rejected;
        Header.Modify(true);
        Notify(Header."Requested By", 'Your asset request %1 has been rejected.', Header."No.");
    end;

    procedure Cancel(var Header: Record "Asset Request Header")
    begin
        Header.TestField(Status, Header.Status::"Pending Approval");
        CloseRemaining(Header."No.");
        Header.Status := Header.Status::Open;
        Header.Modify(true);
    end;

    local procedure SetDecision(var Entry: Record "Asset Approval Entry"; NewStatus: Enum "Asset Stage Status")
    begin
        Entry.TestField(Status, Entry.Status::Open);
        CheckMayAct(Entry);
        Entry."Actioned By" := CopyStr(UserId(), 1, MaxStrLen(Entry."Actioned By"));
        Entry.Status := NewStatus;
        Entry."Actioned Date-Time" := CurrentDateTime();
        Entry.Modify(true);
    end;

    local procedure CheckMayAct(Entry: Record "Asset Approval Entry")
    var
        Header: Record "Asset Request Header";
        Delegation: Record "Asset Approval Delegation";
    begin
        if Entry."Approver ID" = UserId() then
            exit;
        Header.Get(Entry."Document No.");
        if (Header."Requested By" <> UserId()) and FindDelegation(Entry."Approver ID", Delegation) then
            if Delegation."Delegate ID" = UserId() then
                exit;
        Error('Only %1 or an active delegate can act on this approval.', Entry."Approver ID");
    end;

    local procedure FindDelegation(ApproverID: Code[50]; var Delegation: Record "Asset Approval Delegation"): Boolean
    begin
        Delegation.SetRange("Approver ID", ApproverID);
        Delegation.SetFilter("From Date", '<=%1', Today());
        Delegation.SetFilter("To Date", '>=%1', Today());
        exit(Delegation.FindLast());
    end;

    local procedure NotifyApprover(Entry: Record "Asset Approval Entry")
    var
        Delegation: Record "Asset Approval Delegation";
    begin
        Notify(Entry."Approver ID", 'Asset request %1 is waiting for your approval.', Entry."Document No.");
        if FindDelegation(Entry."Approver ID", Delegation) then
            Notify(Delegation."Delegate ID", 'Asset request %1 is waiting for your approval as delegate.', Entry."Document No.");
    end;

    // Moves overdue approvals to the escalation user. It never approves automatically.
    procedure EscalateOverdue()
    var
        Entry: Record "Asset Approval Entry";
        Header: Record "Asset Request Header";
    begin
        Entry.SetRange(Status, Entry.Status::Open);
        Entry.SetFilter("Due Date", '<>%1&<%2', 0D, Today());
        if Entry.FindSet(true) then
            repeat
                Header.Get(Entry."Document No.");
                if (Entry."Escalate To" <> '') and (Entry."Escalate To" <> Header."Requested By") then begin
                    Entry."Escalated From" := Entry."Approver ID";
                    Entry."Approver ID" := Entry."Escalate To";
                    Entry."Due Date" := 0D;
                    Entry.Modify(true);
                    NotifyApprover(Entry);
                end;
            until Entry.Next() = 0;
    end;

    local procedure OpenNextStage(var Header: Record "Asset Request Header")
    var
        Entry: Record "Asset Approval Entry";
        NextStage: Integer;
    begin
        Entry.SetCurrentKey("Document No.", Status, "Stage No.");
        Entry.SetRange("Document No.", Header."No.");
        Entry.SetRange(Status, Entry.Status::Waiting);
        if not Entry.FindFirst() then begin
            Complete(Header);
            exit;
        end;

        NextStage := Entry."Stage No.";
        Entry.SetRange("Stage No.", NextStage);
        while Entry.FindFirst() do begin
            Entry.Status := Entry.Status::Open;
            Entry.Modify(true);
            Notify(Entry."Approver ID", 'Asset request %1 is waiting for your approval.', Header."No.");
        end;
    end;

    local procedure Complete(var Header: Record "Asset Request Header")
    var
        Line: Record "Asset Request Line";
    begin
        Line.SetRange("Document No.", Header."No.");
        if Line.FindSet(true) then
            repeat
                if Line."Approved Quantity" = 0 then
                    Line.Validate("Approved Quantity", Line.Quantity);
                Line.Status := Line.Status::Approved;
                Line.Modify(true);
            until Line.Next() = 0;

        Header.Status := Header.Status::Approved;
        Header."Approved By" := CopyStr(UserId(), 1, MaxStrLen(Header."Approved By"));
        Header."Approval Date-Time" := CurrentDateTime();
        Header.Modify(true);
        Notify(Header."Requested By", 'Your asset request %1 has been approved.', Header."No.");
    end;

    local procedure CloseRemaining(DocumentNo: Code[20])
    var
        Entry: Record "Asset Approval Entry";
    begin
        Entry.SetRange("Document No.", DocumentNo);
        Entry.SetFilter(Status, '%1|%2', Entry.Status::Waiting, Entry.Status::Open);
        Entry.ModifyAll(Status, Entry.Status::Cancelled, true);
    end;

    local procedure Notify(UserName: Code[50]; MessageText: Text; DocumentNo: Code[20])
    var
        NotificationMgt: Codeunit "Asset Notification Management";
    begin
        NotificationMgt.Notify(UserName, StrSubstNo(MessageText, DocumentNo), DocumentNo);
    end;
}