-- 5. Create a query which selects all users that live withing 100 kms of Kiev.

DECLARE @Kyiv GEOGRAPHY =
    geography::Point(50.4501, 30.5234, 4326);

SELECT DISTINCT u.*
FROM dbo.[User] u
JOIN dbo.Address a
    ON a.UserId = u.Id
WHERE a.LatLng.STDistance(@Kyiv) <= 100000;