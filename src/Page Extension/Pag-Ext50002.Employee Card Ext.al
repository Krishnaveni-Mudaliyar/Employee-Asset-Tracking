pageextension 50002 "Employee Card Ext." extends "Employee Card"
{
    layout
    {
        addlast(FactBoxes)
        {
            part(AssignedAssets; "Employee Active Asset Assign")
            {
                ApplicationArea = All;
                Caption = 'Assigned Assets';
                SubPageLink = "Employee No." = field("No.");
            }
        }
    }
    actions
    {
        addlast(Processing)
        {
            action(RequestAsset)
            {
                ApplicationArea = All;
                Caption = 'Request Asset';
                Image = NewDocument;
                ToolTip = 'Create a new asset request for this employee.';

                trigger OnAction()
                var
                    AssetRequestHeader: Record "Asset Request Header";
                begin
                    AssetRequestHeader.Init();
                    AssetRequestHeader.Validate("Employee No.", Rec."No.");
                    AssetRequestHeader.Insert(true);

                    PAGE.Run(PAGE::"Asset Request Card", AssetRequestHeader);
                end;
            }
            action(EmployeeAssetReport)
            {
                ApplicationArea = All;
                Caption = 'Employee Asset Report';
                Image = Report;
                ToolTip = 'Runs the employee asset report for this employee';

                trigger OnAction()
                var
                    Employee: Record Employee;

                begin
                    Employee.SetRange("No.", Rec."No.");
                    Report.Run(Report::"Employee Assets", true, false, Employee);
                end;
            }
            action(EmployeeAssignments)
            {
                ApplicationArea = All;
                Caption = 'Asset Assignments';
                Image = History;
                RunObject = page "Asset Assignment List";
                RunPageLink = "Employee No." = field("No.");
                ToolTip = 'Opens all asset assignments for this employee.';
            }
            action(StartAssetClearance)
            {
                ApplicationArea = All;
                Caption = 'Start Asset Clearance';
                Image = ClearLog;
                ToolTip = 'Starts the asset clearance for this employee. Every asset they currently hold becomes a line to return, transfer or mark not recovered.';

                trigger OnAction()
                var
                    ClearanceHeader: Record "Asset Clearance Header";
                    AssetClearanceManagement: Codeunit "Asset Clearance Management";
                    ClearanceNo: Code[20];

                begin
                    ClearanceHeader.SetRange("Employee No.", Rec."No.");
                    ClearanceHeader.SetRange(Status, ClearanceHeader.Status::Open);
                    if ClearanceHeader.FindFirst() then begin
                        Page.Run(Page::"Asset Clearance Card", ClearanceHeader);
                        exit;
                    end;

                    ClearanceNo := AssetClearanceManagement.StartClearance(Rec."No.", Rec."Termination Date");
                    ClearanceHeader.Get(ClearanceNo);
                    Page.Run(Page::"Asset Clearance Card", ClearanceHeader);
                end;
            }
            action(ShowClearances)
            {
                ApplicationArea = All;
                Caption = 'Asset Clearances';
                Image = History;
                RunObject = page "Asset Clearance List";
                RunPageLink = "Employee No." = field("No.");
                ToolTip = 'Opens all asset clearances for this employee.';
            }
        }
    }
}