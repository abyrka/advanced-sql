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

-- Reset identity values

DBCC CHECKIDENT ('dbo.[Address]', RESEED, 0);
DBCC CHECKIDENT ('dbo.[User]', RESEED, 0);

-- Insert users

INSERT INTO dbo.[User] (Name, Age, Gender, Attributes)
VALUES
('Oleksandr', 32, 'Male', '{"height":182,"hobby":"boxing"}'),
('Dmytro', 28, 'Male', '{"height":178,"sport":"football"}'),
('Andrii', 35, 'Male', '{"height":180,"hobby":"running"}'),
('Serhii', 41, 'Male', '{"height":175}'),

('Iryna', 29, 'Female', '{"height":170,"hobby":"yoga"}'),
('Oksana', 33, 'Female', '{"height":169,"pet":"dog"}'),
('Natalia', 38, 'Female', '{"height":172}'),
('Kateryna', 26, 'Female', '{"height":168}');


-- Insert addresses (Kyiv and other cities)

INSERT INTO dbo.[Address] (UserId, LatLng, Address)
VALUES
(1, geography::Point(50.4501, 30.5234, 4326), 'Kyiv Center'),
(1, geography::Point(50.4547, 30.5238, 4326), 'Kyiv Pechersk'),
(2, geography::Point(50.4017, 30.3928, 4326), 'Kyiv outskirts'),
(5, geography::Point(50.4600, 30.5200, 4326), 'Kyiv Obolon'),
(3, geography::Point(49.8397, 24.0297, 4326), 'Lviv center'),
(4, geography::Point(49.9935, 36.2304, 4326), 'Kharkiv center'),
(6, geography::Point(46.4825, 30.7233, 4326), 'Odessa center'),
(7, geography::Point(48.4647, 35.0462, 4326), 'Dnipro center'),
(8, geography::Point(50.5000, 30.3000, 4326), 'Irpin');