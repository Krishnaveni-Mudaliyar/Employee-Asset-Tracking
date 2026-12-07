page 50024 "Asset Role Center"
{
    ApplicationArea = All;
    Caption = 'Asset Management';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Headline; "Asset Headline")
            {
                ApplicationArea = All;
            }
            part(Activities; "Asset Activities")
            {
                ApplicationArea = All;
            }
            part(StatusChart; "Asset Status Chart")
            {
                ApplicationArea = All;
            }
            part(CategoryChart; "Asset Category Chart")
            {
                ApplicationArea = All;
            }
            part(AssignmentChart; "Asset Assignment Chart")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Sections)
        {
            group(AssetsSection)
            {
                Caption = 'Assets';

                action(Assets)
                {
                    ApplicationArea = All;
                    Caption = 'Assets';
                    RunObject = page "Fixed Asset List";
                    ToolTip = 'Open the list of assets.';
                }

                action(Requests)
                {
                    ApplicationArea = All;
                    Caption = 'Asset Requests';
                    RunObject = page "Asset Request List";
                    ToolTip = 'Opens Asset Requests.';
                }

                action(Assignments)
                {
                    ApplicationArea = All;
                    Caption = 'Assignments';
                    RunObject = page "Asset Assignment List";
                    ToolTip = 'Opens Assignments.';
                }

                action(Returns)
                {
                    ApplicationArea = All;
                    Caption = 'Returns';
                    RunObject = page "Asset Return List";
                    ToolTip = 'Opens Returns.';
                }

                action(Transfers)
                {
                    ApplicationArea = All;
                    Caption = 'Transfers';
                    RunObject = page "Asset Transfer List";
                    ToolTip = 'Opens Transfers.';
                }

                action(Maintenance)
                {
                    ApplicationArea = All;
                    Caption = 'Maintenance';
                    RunObject = page "Asset Maintenance List";
                    ToolTip = 'Opens Maintenance.';
                }
                action(Stocktakes)
                {
                    ApplicationArea = All;
                    Caption = 'Stocktakes';
                    RunObject = page "Asset Stocktake List";
                    ToolTip = 'Opens the asset stocktakes.';
                }
                action(Clearances)
                {
                    ApplicationArea = All;
                    Caption = 'Asset Clearances';
                    RunObject = page "Asset Clearance List";
                    ToolTip = 'Opens the asset clearances for employees who are leaving.';
                }
                action(Disposals)
                {
                    ApplicationArea = All;
                    Caption = 'Disposals';
                    RunObject = page "Asset Disposal List";
                    ToolTip = 'Opens Disposals.';
                }

                action(Notifications)
                {
                    ApplicationArea = All;
                    Caption = 'Notifications';
                    RunObject = page "Asset Notifications";
                    ToolTip = 'Open your asset notifications.';
                }
            }

            group(SetupSection)
            {
                Caption = 'Setup';

                action(AssetSetup)
                {
                    ApplicationArea = All;
                    Caption = 'Asset Setup';
                    RunObject = page "Asset Setup";
                    ToolTip = 'Opens Asset Setup.';
                }

                action(Categories)
                {
                    ApplicationArea = All;
                    Caption = 'Categories';
                    RunObject = page "Asset Category List";
                    ToolTip = 'Opens Categories.';
                }

                action(SubCategories)
                {
                    ApplicationArea = All;
                    Caption = 'Sub Categories';
                    RunObject = page "Asset Sub Category List";
                    ToolTip = 'Open the list of asset sub categories.';
                }

                action(Brands)
                {
                    ApplicationArea = All;
                    Caption = 'Brands';
                    RunObject = page "Asset Brand List";
                    ToolTip = 'Opens Brands.';
                }
            }
        }

        area(Creation)
        {
            action(NewRequest)
            {
                ApplicationArea = All;
                Caption = 'New Asset Request';
                Image = NewDocument;
                RunObject = page "Asset Request Card";
                RunPageMode = Create;
                ToolTip = 'Create a new asset request.';
            }
        }

        area(Embedding)
        {
            action(EmbedFixedAssets)
            {
                ApplicationArea = All;
                Caption = 'Fixed Assets';
                RunObject = page "Fixed Asset List";
                ToolTip = 'Opens Fixed Assets.';
            }

            action(EmbedRequests)
            {
                ApplicationArea = All;
                Caption = 'Asset Requests';
                RunObject = page "Asset Request List";
                ToolTip = 'Opens Asset Requests.';
            }

            action(EmbedNotifications)
            {
                ApplicationArea = All;
                Caption = 'Notifications';
                RunObject = page "Asset Notifications";
                ToolTip = 'Opens Notifications.';
            }
        }
        area(Reporting)
        {
            action(RepRegister)
            {
                ApplicationArea = All;
                Caption = 'Asset Register';
                RunObject = report "Asset Register";
                ToolTip = 'Opens Asset Register.';
            }

            action(RepOverdue)
            {
                ApplicationArea = All;
                Caption = 'Overdue Assets';
                RunObject = report "Overdue Assets";
                ToolTip = 'Opens Overdue Assets.';
            }

            action(RepPending)
            {
                ApplicationArea = All;
                Caption = 'Pending Requests';
                RunObject = report "Pending Asset Requests";
                ToolTip = 'Opens Pending Requests.';
            }

            action(RepEmployee)
            {
                ApplicationArea = All;
                Caption = 'Employee Assets';
                RunObject = report "Employee Assets";
                ToolTip = 'Opens Employee Assets.';
            }

            action(RepAssignment)
            {
                ApplicationArea = All;
                Caption = 'Assignments';
                RunObject = report "Asset Assignments";
                ToolTip = 'Opens Assignments.';
            }

            action(RepHandover)
            {
                ApplicationArea = All;
                Caption = 'Handover';
                RunObject = report "Asset Handover";
                ToolTip = 'Opens Handover.';
            }

            action(RepReturn)
            {
                ApplicationArea = All;
                Caption = 'Returns';
                RunObject = report "Asset Return";
                ToolTip = 'Opens Returns.';
            }

            action(RepHistory)
            {
                ApplicationArea = All;
                Caption = 'Asset History';
                RunObject = report "Asset History";
                ToolTip = 'Opens Asset History.';
            }
            action(RepAssignmentHistory)
            {
                ApplicationArea = All;
                Caption = 'Assignment History';
                Image = Report;
                RunObject = report "Asset Assignment History";
                ToolTip = 'Opens the asset assignment history report.';
            }
            action(RepLabel)
            {
                ApplicationArea = All;
                Caption = 'Asset Labels';
                Image = BarCode;
                RunObject = report "Asset Label";
                ToolTip = 'Prints asset labels.';
            }
            action(RepWarranty)
            {
                ApplicationArea = All;
                Caption = 'Warranty Expiry';
                Image = Report;
                RunObject = report "Warranty Expiry";
                ToolTip = 'Lists assets whose warranty is about to end.';
            }
            action(RepMaintenanceCost)
            {
                ApplicationArea = All;
                Caption = 'Maintenance Cost';
                Image = Report;
                RunObject = report "Maintenance Cost";
                ToolTip = 'Shows what each maintenance job cost, by asset and vendor.';
            }
            action(RepDisposalRegister)
            {
                ApplicationArea = All;
                Caption = 'Disposal Register';
                Image = Report;
                RunObject = report "Disposal Register";
                ToolTip = 'Lists the assets that have been disposed of, with reasons and dates.';
            }
            action(RepStocktakeVariance)
            {
                ApplicationArea = All;
                Caption = 'Stocktake Variance';
                Image = Report;
                RunObject = report "Stocktake Variance";
                ToolTip = 'Lists the assets that were missing or in the wrong place during a stocktake.';
            }
            action(RepUtilisation)
            {
                ApplicationArea = All;
                Caption = 'Asset Utilisation';
                Image = Report;
                RunObject = report "Asset Utilisation";
                ToolTip = 'Shows how many days each asset was in use and how many it sat idle.';
            }
            action(RepByCategory)
            {
                ApplicationArea = All;
                Caption = 'Assets by Category and Status';
                Image = Report;
                RunObject = report "Assets by Category and Status";
                ToolTip = 'Summarises how many assets are in each status, by category.';
            }
        }
    }
}