-- 4. Create query which selects users that have attributes.hight > 170

SELECT *
FROM dbo.[User]
WHERE TRY_CAST(JSON_VALUE(Attributes,'$.height') AS INT) > 170;