-- 7. Create a MERGE query which actualizes user addresses (inserts missing, updates existing, removes obsolete).

DECLARE @SourceAddresses TABLE
(
    Id INT,
    UserId INT,
    LatLng GEOGRAPHY,
    Address NVARCHAR(255)
);

MERGE dbo.Address AS target
USING @SourceAddresses AS source
ON target.Id = source.Id

WHEN MATCHED THEN
    UPDATE SET
        target.Address = source.Address,
        target.LatLng = source.LatLng

WHEN NOT MATCHED BY TARGET THEN
    INSERT (UserId, LatLng, Address)
    VALUES (source.UserId, source.LatLng, source.Address)

WHEN NOT MATCHED BY SOURCE THEN
    DELETE;