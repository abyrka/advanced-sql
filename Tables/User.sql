CREATE TABLE [User]
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Age INT NOT NULL CHECK (Age >= 0 AND Age <= 99),
    Gender NVARCHAR(20) NOT NULL CHECK (Gender IN ('Unknown','Male','Female')),
    Attributes NVARCHAR(MAX)
);