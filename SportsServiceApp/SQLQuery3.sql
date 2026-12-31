CREATE TABLE ActivityBookings (
    BookingID INT IDENTITY(1,1) PRIMARY KEY,
    SessionID INT NOT NULL,
    MemberName NVARCHAR(100) NOT NULL,
    MemberEmail NVARCHAR(100) NOT NULL,
    PhoneNumber NVARCHAR(20) NOT NULL,
    BookingDate DATE NOT NULL,
    ParticipantsCount INT NOT NULL DEFAULT 1,
    TotalFee DECIMAL(10,2) NOT NULL,
    BookingStatus NVARCHAR(20) NOT NULL DEFAULT 'Confirmed',
    CreatedAt DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_ActivityBookings_Session FOREIGN KEY (SessionID)
        REFERENCES FacilitySessions(SessionID)
);

-- Contoh data awal (pastikan SessionID 1-4 wujud dalam FacilitySessions)
INSERT INTO ActivityBookings (SessionID, MemberName, MemberEmail, PhoneNumber, BookingDate, ParticipantsCount, TotalFee, BookingStatus) VALUES
(1, 'Ahmad Faiz', 'faiz@seriharmoni.my', '012-3456789', '2026-12-28', 2, 50.00, 'Confirmed'),
(2, 'Nurul Huda', 'huda@seriharmoni.my', '019-8765432', '2026-12-28', 1, 120.00, 'Pending'),
(3, 'Daniel Lim', 'daniel@seriharmoni.my', '011-22334455', '2026-12-29', 3, 450.00, 'Confirmed'),
(4, 'Siti Aisyah', 'aisyah@seriharmoni.my', '017-6655443', '2026-12-30', 2, 400.00, 'Cancelled');