-- 6. Create a custom DB function which returns year of birth based on user's age. Use this function in a query.

CREATE FUNCTION [dbo].[GetYearOfBirth]
(
    @Age INT
)
RETURNS INT
AS
BEGIN
    RETURN YEAR(GETDATE()) - @Age;
END