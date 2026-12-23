-- SET 2: AIRLINE SEAT BOOKING
IF DB_ID('AirlineBookingDB') IS NULL CREATE DATABASE AirlineBookingDB;
GO
USE AirlineBookingDB;
GO
DROP TABLE IF EXISTS dbo.Bookings;
DROP TABLE IF EXISTS dbo.Seats;
DROP TABLE IF EXISTS dbo.Flights;
DROP TABLE IF EXISTS dbo.Passengers;
GO

CREATE TABLE dbo.Flights
(
    FlightId INT PRIMARY KEY,
    FlightNumber VARCHAR(10) NOT NULL
);
CREATE TABLE dbo.Passengers
(
    PassengerId INT PRIMARY KEY,
    PassengerName VARCHAR(100) NOT NULL
);
CREATE TABLE dbo.Seats
(
    FlightId INT NOT NULL,
    SeatNo VARCHAR(5) NOT NULL,
    SeatStatus VARCHAR(20) NOT NULL CHECK (SeatStatus IN ('AVAILABLE','BOOKED')),
    PRIMARY KEY (FlightId, SeatNo),
    FOREIGN KEY (FlightId) REFERENCES dbo.Flights(FlightId)
);
CREATE TABLE dbo.Bookings
(
    BookingId INT IDENTITY(1,1) PRIMARY KEY,
    FlightId INT NOT NULL,
    SeatNo VARCHAR(5) NOT NULL,
    PassengerId INT NOT NULL,
    Fare DECIMAL(10,2) NOT NULL,
    BookingDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT UQ_Booking_Flight_Seat UNIQUE (FlightId, SeatNo),
    FOREIGN KEY (FlightId, SeatNo) REFERENCES dbo.Seats(FlightId, SeatNo),
    FOREIGN KEY (PassengerId) REFERENCES dbo.Passengers(PassengerId)
);
GO

INSERT INTO dbo.Flights VALUES (1,'HX101');
INSERT INTO dbo.Passengers VALUES (201,'Anu'),(202,'Bala'),(203,'Charan'),(204,'Divya');
INSERT INTO dbo.Seats VALUES (1,'12A','AVAILABLE'),(1,'12B','AVAILABLE'),(1,'12C','AVAILABLE');
GO

-- TASK 1: Atomic booking. Change passenger/seat/fare for another test.
DECLARE @FlightId INT = 1, @SeatNo VARCHAR(5) = '12A',
        @PassengerId INT = 201, @Fare DECIMAL(10,2) = 4500.00;

BEGIN TRY
    BEGIN TRAN;

    -- Conditional update is the concurrency-safe seat claim.
    UPDATE dbo.Seats WITH (UPDLOCK, HOLDLOCK)
    SET SeatStatus = 'BOOKED'
    WHERE FlightId = @FlightId
      AND SeatNo = @SeatNo
      AND SeatStatus = 'AVAILABLE';

    IF @@ROWCOUNT <> 1
        THROW 52001, 'Seat is not available or does not exist.', 1;

    INSERT INTO dbo.Bookings (FlightId, SeatNo, PassengerId, Fare)
    VALUES (@FlightId, @SeatNo, @PassengerId, @Fare);

    COMMIT TRAN;
    PRINT 'Seat booked successfully.';
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRAN;
    PRINT CONCAT('Booking failed: ', ERROR_MESSAGE());
END CATCH;
GO

SELECT * FROM dbo.Seats;
SELECT * FROM dbo.Bookings;
GO

-- TASK 2: Two-session simulation instructions are in booking_notes.txt.
