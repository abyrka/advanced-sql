-- 1. Create UserAddress view, which has following columns: userId, name, address.

CREATE VIEW [dbo].[UserAddress]
AS
SELECT
    u.Id AS UserId,
    u.Name,
    a.Address
FROM dbo.[User] u
JOIN dbo.Address a ON a.UserId = u.Id;