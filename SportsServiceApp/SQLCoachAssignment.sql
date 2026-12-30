-- Coach Assignment module tables (run against SeriHarmoniSportsDB)

CREATE TABLE Coaches (
    CoachID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Specialty NVARCHAR(50) NOT NULL,
    PhoneNumber NVARCHAR(20) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    Status NVARCHAR(20) NOT NULL DEFAULT 'Active'
);

CREATE TABLE CoachAssignments (
    AssignmentID INT IDENTITY(1,1) PRIMARY KEY,
    CoachID INT NOT NULL,
    ServiceName NVARCHAR(100) NOT NULL,
    AssignedDate DATE NOT NULL,
    TimeSlot NVARCHAR(20) NOT NULL,
    Location NVARCHAR(100) NOT NULL,
    Status NVARCHAR(20) NOT NULL,
    Remarks NVARCHAR(250) NULL,
    CreatedAt DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_CoachAssignments_Coach FOREIGN KEY (CoachID)
        REFERENCES Coaches(CoachID)
);

INSERT INTO Coaches (FullName, Specialty, PhoneNumber, Email, Status) VALUES
('Ahmad Faris bin Zulkifli', 'Badminton', '012-3456789', 'faris@seriharmoni.my', 'Active'),
('Nurul Aina binti Hassan', 'Swimming', '013-2233445', 'aina@seriharmoni.my', 'Active'),
('Lim Wei Jie', 'Basketball', '016-7788990', 'weijie@seriharmoni.my', 'Active'),
('Ravi Kumar a/l Subramaniam', 'Futsal', '017-5566778', 'ravi@seriharmoni.my', 'Active'),
('Siti Hajar binti Omar', 'Fitness', '019-1122334', 'hajar@seriharmoni.my', 'On Leave');

INSERT INTO CoachAssignments (CoachID, ServiceName, AssignedDate, TimeSlot, Location, Status, Remarks) VALUES
(1, 'Junior Badminton Clinic', '2026-12-28', '08:00 - 10:00', 'Badminton Court A', 'Completed', 'Beginner group, 8 pax'),
(4, 'Futsal Tournament Prep', '2026-12-28', '18:00 - 20:00', 'Futsal Arena 1', 'Completed', NULL),
(3, 'Basketball Training', '2026-12-29', '14:00 - 17:00', 'Basketball Hall', 'Ongoing', 'Varsity team'),
(2, 'Learn-to-Swim Class', '2027-01-05', '09:00 - 11:00', 'Olympic Swimming Pool', 'Scheduled', 'Bring kickboards');
