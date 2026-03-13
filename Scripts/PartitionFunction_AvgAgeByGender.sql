-- 8. Create a query which returns userId, gender, age, and average age for his gender. Use PARTITION BY window function for this.

SELECT
    Id AS UserId,
    Gender,
    Age,
    AVG(Age) OVER (PARTITION BY Gender) AS AvgAgeByGender
FROM dbo.[User];