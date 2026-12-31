-- =============================================================
-- AASTMT Tourism & Travel Portal - SQL Server Database Script
-- Compatible with SQL Server Management Studio (SSMS)
-- Target Instance: .\SQLEXPRESS
-- =============================================================

USE master;
GO

IF DB_ID(N'TourismDB') IS NULL
BEGIN
    CREATE DATABASE TourismDB;
END
GO

USE TourismDB;
GO

IF OBJECT_ID(N'dbo.TripRegistrations', N'U') IS NOT NULL DROP TABLE dbo.TripRegistrations;
IF OBJECT_ID(N'dbo.Hotels', N'U') IS NOT NULL DROP TABLE dbo.Hotels;
IF OBJECT_ID(N'dbo.Destinations', N'U') IS NOT NULL DROP TABLE dbo.Destinations;
GO

CREATE TABLE dbo.Destinations (
    DestinationId INT IDENTITY(1,1) PRIMARY KEY,
    DestinationName NVARCHAR(100) NOT NULL,
    Governorate NVARCHAR(80) NOT NULL,
    Category NVARCHAR(60) NOT NULL,
    BestSeason NVARCHAR(60) NOT NULL,
    StudentPriceEGP DECIMAL(10,2) NOT NULL,
    Description NVARCHAR(400) NOT NULL
);
GO

CREATE TABLE dbo.Hotels (
    HotelId INT IDENTITY(1,1) PRIMARY KEY,
    HotelName NVARCHAR(120) NOT NULL,
    City NVARCHAR(80) NOT NULL,
    AccommodationType NVARCHAR(60) NOT NULL,
    PricePerNightEGP DECIMAL(10,2) NOT NULL,
    StudentDiscountPct INT NOT NULL,
    Rating DECIMAL(3,1) NOT NULL,
    Description NVARCHAR(400) NOT NULL
);
GO

CREATE TABLE dbo.TripRegistrations (
    RegistrationId INT IDENTITY(1,1) PRIMARY KEY,
    StudentName NVARCHAR(120) NOT NULL,
    StudentRegNumber NVARCHAR(40) NOT NULL,
    TripName NVARCHAR(120) NOT NULL,
    PreferredDate NVARCHAR(40) NULL,
    RegisteredAt DATETIME NOT NULL DEFAULT GETDATE()
);
GO

SET IDENTITY_INSERT dbo.Destinations ON;
INSERT INTO dbo.Destinations (DestinationId, DestinationName, Governorate, Category, BestSeason, StudentPriceEGP, Description) VALUES
(1, N'Dahab Blue Lagoon', N'South Sinai', N'Coastal & Snorkeling', N'Spring & Autumn', 1850.00, N'Relaxed beach camps, coral reef snorkeling, and affordable Red Sea trips for mid-semester breaks.'),
(2, N'Luxor & Aswan Nile Cruise', N'Luxor / Aswan', N'Historical & Cultural', N'Winter', 3200.00, N'Ancient temples, Valley of the Kings, and scenic Nile sailing during winter term breaks.'),
(3, N'Siwa Oasis', N'Matrouh', N'Desert & Eco-Tourism', N'Autumn & Winter', 2400.00, N'Tranquil desert salt lakes, hot springs, eco-lodges, and Amazigh cultural heritage.'),
(4, N'Alexandria Coast & Citadel', N'Alexandria', N'Day Trip & Heritage', N'All Year', 450.00, N'Quick university day trips featuring Qaitbay Citadel and the Bibliotheca Alexandrina.');
SET IDENTITY_INSERT dbo.Destinations OFF;
GO

SET IDENTITY_INSERT dbo.Hotels ON;
INSERT INTO dbo.Hotels (HotelId, HotelName, City, AccommodationType, PricePerNightEGP, StudentDiscountPct, Rating, Description) VALUES
(2, N'Nile View Inn', N'Aswan', N'3-Star Budget Hotel', 820.00, 20, 4.3, N'Central Nile-front location close to public transit and historical temples.'),
(3, N'Dahab Lagoon Eco-Camp', N'Dahab', N'Eco-Lodge Camp', 480.00, 30, 4.6, N'Beachfront wooden huts with breakfast included and direct reef access.'),
(4, N'Siwa Palm Heritage Lodge', N'Siwa', N'Eco-Lodge Camp', 750.00, 20, 4.7, N'Traditional mud-brick eco-lodge nestled among date palms near natural springs.');
SET IDENTITY_INSERT dbo.Hotels OFF;
GO

SET IDENTITY_INSERT dbo.TripRegistrations ON;
INSERT INTO dbo.TripRegistrations (RegistrationId, StudentName, StudentRegNumber, TripName, PreferredDate, RegisteredAt) VALUES
(1, N'Pishoy Zarif', N'261002933', N'Dahab Blue Lagoon', N'2026-12-18', '2026-12-02T20:22:11'),
(2, N'Ahmed Ali', N'261001842', N'Luxor & Aswan Nile Cruise', N'2027-01-10', '2026-12-02T20:22:11'),
(3, N'Omar Hassan', N'261003115', N'Siwa Oasis', N'2026-12-24', '2026-12-02T20:22:11');
SET IDENTITY_INSERT dbo.TripRegistrations OFF;
GO

SELECT * FROM dbo.Destinations;
SELECT * FROM dbo.Hotels;
SELECT * FROM dbo.TripRegistrations;
GO
