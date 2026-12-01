page 50040 "Extend Assignment Dialog"
{
    Caption = 'Extend Return Dialog';
    PageType = StandardDialog;

    layout
    {
        area(Content)
        {
            group(General)
            {
                ShowCaption = false;

                field(NewReturnDateField; NewReturnDate)
                {
                    ApplicationArea = All;
                    Caption = 'New Return Date';
                    ToolTip = 'Specifies the new date the asset is expected to be returned.';
                }
                field(ReasonField; Reason)
                {
                    ApplicationArea = All;
                    Caption = 'Reason';
                    ToolTip = 'Specifies why the return date is being extended.';
                }
            }
        }
    }
    var
        NewReturnDate: Date;
        Reason: Text[250];

    procedure SetCurrentDate(CurrentReturnDate: Date)
    begin
        NewReturnDate := CurrentReturnDate;
    end;

    procedure GetNewReturnDate(): Date
    begin
        exit(NewReturnDate);
    end;

    procedure GetReason(): Text[250]
    begin
        exit(Reason);
    end;
}
