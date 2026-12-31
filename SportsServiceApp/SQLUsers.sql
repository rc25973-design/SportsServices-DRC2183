-- Staff accounts for Login and Register (run against SeriHarmoniSportsDB)
-- Password holds a salted hash made by PasswordHasher.cs, never the real password.

CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL UNIQUE,
    Password NVARCHAR(200) NOT NULL,
    FullName NVARCHAR(100) NULL,  -- filled by Register
    Email NVARCHAR(100) NULL      -- filled by Register
);

-- Sample accounts for testing: admin / Admin@123 and staff1 / Staff@123
INSERT INTO Users (Username, Password) VALUES
('admin', '100000.gkRzUtkmuYkfz0wfy2Q9HA==.vODKlCC7UsV7tn4HQDpeTGjKzh6B2qs54LjgiWyGBvU='),
('staff1', '100000.dn+fuIzQDg4bPKv2CDiS6A==.WwmY0AYTyTgdlrTJFCwJ4YRRQ3FsJiGUXKoaOpSV5pE=');