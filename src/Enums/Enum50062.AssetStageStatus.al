enum 50062 "Asset Stage Status"
{
    Extensible = true;

    value(0; Waiting)
    {
        Caption = 'Waiting';
    }
    value(1; Open)
    {
        Caption = 'Open';
    }
    value(2; Approved)
    {
        Caption = 'Approved';
    }
    value(3; Rejected)
    {
        Caption = 'Rejected';
    }
    value(4; Cancelled)
    {
        Caption = 'Cancelled';
    }
}