-- Spatial index for geospatial queries

CREATE SPATIAL INDEX IX_Address_LatLng
ON dbo.Address(LatLng)
USING GEOGRAPHY_GRID;