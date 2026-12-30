enum 50061 "Asset Incident Outcome"
{
    Extensible = true;

    value(0; " ") { Caption = ' '; }
    value(1; "Recovered")
    {
        Caption = 'Recovered';
    }
    value(2; "Confirmed Lost")
    {
        Caption = 'Confirmed Lost';
    }
    value(3; "Not Repairable")
    {
        Caption = 'Not Repairable';
    }
}