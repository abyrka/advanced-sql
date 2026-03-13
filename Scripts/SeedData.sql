/*
Post-Deployment Script Template							
--------------------------------------------------------------------------------------
 This file contains SQL statements that will be appended to the build script.		
 Use SQLCMD syntax to include a file in the post-deployment script.			
 Example:      :r .\myfile.sql								
 Use SQLCMD syntax to reference a variable in the post-deployment script.		
 Example:      :setvar TableName MyTable							
               SELECT * FROM [$(TableName)]					
--------------------------------------------------------------------------------------
*/

-- Clean existing data

DELETE FROM dbo.[Address];
DELETE FROM dbo.[User];

-- Insert users

INSERT INTO dbo.[User] (Name, Age, Gender, Attributes)
VALUES
('Alex', 30, 'Male', '{"height":180,"hobby":"boxing"}'),
('Maria', 25, 'Female', '{"height":168,"pet":"cat"}'),
('John', 40, 'Male', '{"height":175}'),
('Anna', 35, 'Female', '{"height":172}');


-- Insert addresses (Kyiv and other cities)

INSERT INTO dbo.[Address] (UserId, LatLng, Address)
VALUES
(1, geography::Point(50.4501, 30.5234, 4326), 'Kyiv center'),
(1, geography::Point(50.4547, 30.5238, 4326), 'Kyiv Pechersk'),
(2, geography::Point(50.4017, 30.3928, 4326), 'Kyiv outskirts'),
(3, geography::Point(49.8397, 24.0297, 4326), 'Lviv'),
(4, geography::Point(50.4600, 30.5200, 4326), 'Kyiv Obolon');
