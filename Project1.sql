/*
Names: Momen Suliman
Class: CS3810
Project 1
*/

-- The Tour Guides Table
CREATE TABLE Guide (
    GuideID INT PRIMARY KEY AUTO_INCREMENT,
    GuideName VARCHAR(30) NOT NULL,
    CertYear INT NOT NULL,
    Eligible CHAR(5) NOT NULL,
    CHECK (
        (CertYear > 2010 AND Eligible = 'TRUE') OR
        (CertYear <= 2010 AND Eligible = 'FALSE')
    )
);

-- The Customers Table
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(50),
    Email VARCHAR(100) UNIQUE NOT NULL
)AUTO_INCREMENT = 201;

-- The Adventures Table
CREATE TABLE Adventure (
    AdventureID INT PRIMARY KEY AUTO_INCREMENT,
    AdventureName VARCHAR(100) NOT NULL,
    Location VARCHAR(50) NOT NULL,
    Date DATE NOT NULL,
    Type VARCHAR(10) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    GuideID INT,

    CONSTRAINT ChkType CHECK (Type IN ('Hiking', 'Rafting', 'Skiing')),
    CONSTRAINT ChkPrice CHECK (Price >= 20 AND Price <= 500),
    CONSTRAINT ChkLocationDate UNIQUE (Location, Date),
    CONSTRAINT ChkAdventure UNIQUE (AdventureID, Date, GuideID),
    CONSTRAINT ChkGuide UNIQUE (GuideID, Date),
    
    FOREIGN KEY (GuideID) REFERENCES Guide(GuideID) ON DELETE CASCADE
)AUTO_INCREMENT = 101;

-- The Bookings Table
CREATE TABLE Booking (
    BookingID INT PRIMARY KEY AUTO_INCREMENT,
    AdventureID INT NOT NULL,
    BookingDate DATE NOT NULL,
    CustomerID INT,
    Email VARCHAR(100) NOT NULL,

    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID) ON UPDATE CASCADE,
    FOREIGN KEY (Email) REFERENCES Customer(Email) ON UPDATE CASCADE
)AUTO_INCREMENT = 301;

-- Insert Statements
INSERT INTO Guide (GuideName, CertYear, Eligible) VALUES 
    ('Maya Rivers', 2012,'TRUE'),
    ('Elijah Peak', 2008,'FALSE'),
    ('Sierra Trail', 2016,'TRUE'),
    ('Logan Snow', 2015,'TRUE'),
    ('Ava Cliff', 2021,'TRUE'),
    ('Emmet Clark', 2025,'TRUE');
    -- added Emmet as a guide without adventures!

INSERT INTO Adventure (AdventureName, Location, Type, Price, Date, GuideID) VALUES 
    ('Estes Trek', 'Estes Park', 'Hiking', 150, '2024-07-12', 1),
    ('Aspen Raft', 'Aspen', 'Rafting', 200, '2024-07-14', 2),
    ('Garden Hike', 'Garden of the Gods', 'Hiking', 90, '2024-08-01', 3),
    ('Snowy Run', 'Aspen', 'Skiing', 180, '2024-12-20', 4),
    ('Eagle Ridge', 'Eagle', 'Hiking', 120, '2024-09-05', 1),
    ('Denver Drift', 'Denver', 'Rafting', 250, '2024-07-20', 5);
    /* violating statements
    -- ('Asphalt Heat', 'Denver', 'Racing', 700, '2025-07-20', 3), 
        the following INSERT violates the ChkPrice CONSTRAINT because its over 500+
    -- ('Momentum Marathon', 'Boulder', 'Running', 10, '2023-06-23', 2);
        the following INSERT violates the ChkType CONSTRAINT because its 'running' which isn't included
    */
INSERT INTO Customer (CustomerName, Email) VALUES 
    ('Nina Lake', 'nina@gmail.com'),
    ('Owen Ridge', 'owen@yahoo.com'),
    ('Emma Stone', 'emma@gmail.com'),
    ('Liam Boulder', 'liam@msudenver.edu');

INSERT INTO Booking (CustomerID, AdventureID, BookingDate, Email) VALUES
    (201, 101, '2024-06-15', 'nina@gmail.com'),
    (202, 102, '2024-06-16', 'owen@yahoo.com'),
    (201, 103, '2024-06-20', 'nina@gmail.com'),
    (203, 104, '2024-06-21', 'emma@gmail.com'),
    (204, 105, '2024-06-25', 'liam@msudenver.edu'),
    (204, 106, '2024-06-28', 'liam@msudenver.edu'),
    (202, 101, '2024-07-01', 'owen@yahoo.com');

-- Pre-view Selections DATA as is!
SELECT * FROM Guide; SELECT '';
SELECT * FROM Adventure; SELECT '';
SELECT * FROM Customer; SELECT '';
SELECT * FROM Booking; SELECT '';

                                        -- SQL Tasks 1-10
-- Update Statements
-- Task 5
UPDATE Adventure SET Price = 20 WHERE AdventureID = 103;
-- updated the price on an adventure to reflect a Sale/Promo!

-- Delete Statements
-- Task 6
DELETE FROM Guide WHERE GuideID = 1;
SELECT * FROM Adventure; SELECT '';

-- Select Statements
SELECT ''; SELECT ''; SELECT '';
-- Task 1
SELECT * FROM Adventure WHERE Location = 'Aspen' AND Price < 300; SELECT '';

-- Task 2
SELECT * FROM Booking WHERE Email LIKE '%@gmail.com'; SELECT '';

-- Task 3
SELECT * FROM Adventure WHERE GuideID IN (
    SELECT GuideID FROM Guide WHERE CertYear > 2015 ); SELECT '';

-- Task 4
SELECT GuideID, COUNT(*) AS AdventureCount FROM Adventure GROUP BY GuideID; SELECT '';

-- Task 7
ALTER TABLE Booking ADD CONSTRAINT UniqueBooking UNIQUE (BookingID, BookingDate, Email);
ALTER TABLE Booking DROP INDEX UniqueBooking;

-- Task 8
SELECT c.CustomerID, c.CustomerName, COUNT(b.BookingID) AS BookingCount FROM Customer c
JOIN Booking b ON c.CustomerID = b.CustomerID GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(b.BookingID) > 1; SELECT '';

-- Task 9
SELECT GuideID, GuideName FROM Guide WHERE GuideID NOT IN (
    SELECT DISTINCT GuideID FROM Adventure WHERE GuideID IS NOT NULL ); SELECT '';

-- Task 10
SELECT Type, ROUND(AVG(Price), 2) AS AveragePrice FROM Adventure GROUP BY Type;

