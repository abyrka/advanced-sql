CREATE TABLE [dbo].[Address]
(
    [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UserId] INT NOT NULL,
    [LatLng] GEOGRAPHY NOT NULL,
    [Address] NVARCHAR(MAX) NOT NULL,

    CONSTRAINT FK_Address_User
        FOREIGN KEY (UserId)
        REFERENCES [dbo].[User](Id),

    INDEX IX_Address_UserId (UserId)
); 