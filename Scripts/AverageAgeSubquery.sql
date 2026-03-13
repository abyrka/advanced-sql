-- 2. Create a query which returns users with an age bigger than an average (use subquery to compute average age)

SELECT *
FROM dbo.[User]
WHERE Age >
(
    SELECT AVG(Age)
    FROM dbo.[User]
);