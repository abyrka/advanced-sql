-- 7. Create a MERGE query which actualizes user addresses (inserts missing, updates existing, removes obsolete).

DECLARE @SourceAddresses TABLE
(
    Id INT,
    UserId INT,
    LatLng GEOGRAPHY,
    Address NVARCHAR(255)
);

INSERT INTO @SourceAddresses VALUES
-- UPDATE existing address for Oleksandr
(1, 1, geography::Point(50.4501, 30.5234, 4326), 'Kyiv Center Updated'),
-- KEEP address for Dmytro (same data)
(3, 2, geography::Point(50.4017, 30.3928, 4326), 'Kyiv outskirts'),
-- INSERT new address for Iryna
(NULL, 5, geography::Point(50.4700, 30.5000, 4326), 'Kyiv Troyeshchyna'),
-- INSERT second address for Kateryna
(NULL, 8, geography::Point(50.5100, 30.3000, 4326), 'Irpin New District');

MERGE dbo.Address AS target
USING @SourceAddresses AS source
ON target.Id = source.Id AND target.UserId = source.UserId

WHEN MATCHED THEN
    UPDATE SET
        target.Address = source.Address,
        target.LatLng = source.LatLng

WHEN NOT MATCHED BY TARGET THEN
    INSERT (UserId, LatLng, Address)
    VALUES (source.UserId, source.LatLng, source.Address)

WHEN NOT MATCHED BY SOURCE THEN
    DELETE;