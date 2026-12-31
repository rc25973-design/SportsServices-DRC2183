IF OBJECT_ID('dbo.ActivityBookings', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.ActivityBookings (
        BookingID INT IDENTITY(1,1) PRIMARY KEY,
        SessionID INT NOT NULL,
        MemberName NVARCHAR(100) NOT NULL,
        MemberEmail NVARCHAR(100) NOT NULL,
        PhoneNumber NVARCHAR(20) NOT NULL,
        BookingDate DATE NOT NULL,
        ParticipantsCount INT NOT NULL DEFAULT 1,
        TotalFee DECIMAL(10,2) NOT NULL,
        BookingStatus NVARCHAR(20) NOT NULL DEFAULT 'Confirmed',
        CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
    );
END;

-- Run SQLQuery3.sql first. This stops a session from being deleted while it still has bookings.
IF OBJECT_ID('dbo.FK_ActivityBookings_Session', 'F') IS NULL
    ALTER TABLE dbo.ActivityBookings ADD CONSTRAINT FK_ActivityBookings_Session
        FOREIGN KEY (SessionID) REFERENCES dbo.FacilitySessions(SessionID);

IF NOT EXISTS (SELECT 1 FROM dbo.ActivityBookings)
BEGIN
    INSERT INTO dbo.ActivityBookings
        (SessionID, MemberName, MemberEmail, PhoneNumber, BookingDate, ParticipantsCount, TotalFee, BookingStatus)
    VALUES
        (1, N'Ahmad Faiz',  N'faiz@seriharmoni.my',   N'012-3456789', CAST(GETDATE() AS DATE), 2,  50.00,  N'Confirmed'),
        (2, N'Nurul Huda',  N'huda@seriharmoni.my',   N'019-8765432', CAST(GETDATE() AS DATE), 1,  120.00, N'Pending'),
        (3, N'Daniel Lim',  N'daniel@seriharmoni.my', N'011-2233445', CAST(GETDATE() AS DATE), 3,  450.00, N'Confirmed'),
        (4, N'Siti Aisyah', N'aisyah@seriharmoni.my', N'017-6655443', CAST(GETDATE() AS DATE), 2,  400.00, N'Cancelled');
END;

SELECT * FROM dbo.ActivityBookings;