-- Sample Seed Data for TEA RFO 701-26-015 POC
MERGE bond.LeaRegistry AS target
USING (VALUES
    ('057905', N'Dallas ISD', 'ISD', 10, 1),
    ('227901', N'Austin ISD', 'ISD', 13, 1),
    ('101801', N'Charter Bond Academy', 'CHARTER', 4, 1)
) AS src (Cdn, LeaName, LeaType, EscRegion, IsActive)
ON target.Cdn = src.Cdn
WHEN NOT MATCHED THEN
    INSERT (Cdn, LeaName, LeaType, EscRegion, IsActive)
    VALUES (src.Cdn, src.LeaName, src.LeaType, src.EscRegion, src.IsActive);
GO
