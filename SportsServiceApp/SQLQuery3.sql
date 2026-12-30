CREATE TABLE SportsFacilities (
    FacilityID INT IDENTITY(1,1) PRIMARY KEY,
    FacilityName NVARCHAR(100) NOT NULL,
    MaxCapacity INT NOT NULL,
    HourlyRate DECIMAL(10,2) NOT NULL,
    FacilityType NVARCHAR(50) NOT NULL DEFAULT 'Indoor Court',
    LocationZone NVARCHAR(100) NOT NULL DEFAULT 'Block A - Level 1',
    Status NVARCHAR(20) NOT NULL DEFAULT 'Active'
);

CREATE TABLE FacilitySessions (
    SessionID INT IDENTITY(1,1) PRIMARY KEY,
    FacilityID INT NOT NULL,
    SessionDate DATE NOT NULL,
    StartTime TIME NOT NULL,
    EndTime TIME NOT NULL,
    SessionType NVARCHAR(50) NOT NULL,
    MaxSlots INT NOT NULL,
    BookedSlots INT NOT NULL DEFAULT 0,
    Status NVARCHAR(20) NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_FacilitySessions_Facility FOREIGN KEY (FacilityID)
        REFERENCES SportsFacilities(FacilityID)
);

INSERT INTO SportsFacilities (FacilityName, MaxCapacity, HourlyRate, FacilityType, LocationZone, Status) VALUES
('Badminton Court A', 4, 25.00, 'Indoor Court', 'Block A - Level 1', 'Active'),
('Futsal Arena 1', 14, 120.00, 'Outdoor Arena', 'Zone B - Outdoor', 'Active'),
('Basketball Hall', 20, 150.00, 'Multi-Purpose Hall', 'Block A - Main Hall', 'Active'),
('Olympic Swimming Pool', 40, 200.00, 'Aquatic', 'Aquatic Centre - Wing C', 'Active'),
('Squash Court 2', 2, 40.00, 'Indoor Court', 'Block A - Level 2', 'Maintenance');

INSERT INTO FacilitySessions (FacilityID, SessionDate, StartTime, EndTime, SessionType, MaxSlots, BookedSlots, Status) VALUES
(1, '2026-12-28', '08:00', '10:00', 'Public Open', 4, 4, 'Scheduled'),
(2, '2026-12-28', '18:00', '20:00', 'Tournament', 14, 12, 'Scheduled'),
(3, '2026-12-29', '14:00', '17:00', 'Training', 20, 15, 'Ongoing'),
(4, '2026-12-30', '09:00', '11:00', 'Public Open', 40, 25, 'Completed');
