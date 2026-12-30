report 50068 "Asset Age and Holder"
{
    Caption = 'Asset Age and Holder';
    ProcessingOnly = true;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(Asset; "Fixed Asset")
        {
            RequestFilterFields = "No.", "Asset Status";

            trigger OnAfterGetRecord()
            var
                AssetAssignment: Record "Asset Assignment";
                Employee: Record Employee;
                AssignedOn: Text;

            begin
                AssetAssignment.SetRange("Asset No.", Asset."No.");
                AssetAssignment.SetRange(Active, true);

                if AssetAssignment.FindLast() then begin
                    if Employee.Get(AssetAssignment."Employee No.") then
                        AssignedOn := Format(AssetAssignment."Assignment Date");
                end;

                ExcelBuffer.NewRow();
                ExcelBuffer.AddColumn(Asset."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Asset.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Format(Asset."Purchase Date"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Asset.GetAssetAge(), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Format(Asset."Asset Status"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Employee."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Employee.FullName(), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Employee."Job Title", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Employee."Mobile Phone No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Employee."Company E-Mail", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(AssignedOn, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName) { }
            }
        }
        actions
        {
            area(Processing) { }
        }
    }

    trigger OnPreReport()
    begin
        ExcelBuffer.AddColumn('Asset No.', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Description', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Purchase Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Age', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Status', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Employee No.', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Employee Name', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Job Title', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Mobile No.', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('E-Mail', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Assigned On', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
    end;

    trigger OnPostReport()
    begin
        ExcelBuffer.CreateNewBook('Asset Age');
        ExcelBuffer.WriteSheet('Asset Age', CompanyName(), UserId());
        ExcelBuffer.CloseBook();
        ExcelBuffer.OpenExcel();
    end;

    var
        ExcelBuffer: Record "Excel Buffer" temporary;
}