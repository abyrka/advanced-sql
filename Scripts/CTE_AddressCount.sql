-- 3. Create a query with CTE. Create a CTE that has the same fields as a view from task #1, and then select following coluns: userId, number of addresses

WITH UserAddressCTE AS
(
    SELECT
        u.Id AS UserId,
        u.Name,
        a.Address
    FROM dbo.[User] u
    JOIN dbo.Address a
        ON a.UserId = u.Id
)
SELECT
    UserId,
    COUNT(*) AS AddressCount
FROM UserAddressCTE
GROUP BY UserId;