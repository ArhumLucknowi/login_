-- =====================================================
-- JUNIOR OSMS — FINAL COMPLETE DATABASE SCRIPT
-- Run this in SSMS 20 on a fresh instance
-- Password for all sample users: Password@123
-- =====================================================

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'JuniorOSMSDB')
BEGIN
    ALTER DATABASE JuniorOSMSDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE JuniorOSMSDB;
END
GO

CREATE DATABASE JuniorOSMSDB;
GO

USE JuniorOSMSDB;
GO

-- =====================================================
-- TABLES
-- =====================================================

-- Schools
CREATE TABLE Schools (
    SerialNo    INT           IDENTITY(1,1) PRIMARY KEY,
    SchoolId    NVARCHAR(20)  NOT NULL UNIQUE,
    SchoolName  NVARCHAR(200) NOT NULL,
    Address     NVARCHAR(500) NULL,
    Phone       NVARCHAR(20)  NULL,
    Email       NVARCHAR(200) NULL,
    LogoUrl     NVARCHAR(500) NULL,
    CreatedAt   DATETIME2     NOT NULL DEFAULT GETDATE()
);
GO

-- Users (Admin, Teacher, Parent)
CREATE TABLE Users (
    SerialNo      INT           IDENTITY(1,1) PRIMARY KEY,
    UserId        NVARCHAR(50)  NOT NULL UNIQUE,
    SchoolId      NVARCHAR(20)  NOT NULL,
    UserType      NVARCHAR(20)  NOT NULL,
    FullName      NVARCHAR(200) NOT NULL,
    Email         NVARCHAR(200) NULL,
    Phone         NVARCHAR(20)  NULL,
    PasswordHash  NVARCHAR(500) NOT NULL,
    PasswordSalt  NVARCHAR(500) NOT NULL,
    FCMToken      NVARCHAR(500) NULL,
    IsActive      BIT           NOT NULL DEFAULT 1,
    CreatedAt     DATETIME2     NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Users_Schools FOREIGN KEY (SchoolId) REFERENCES Schools(SchoolId),
    CONSTRAINT CHK_UserType CHECK (UserType IN ('Admin','Teacher','Parent'))
);
GO

-- Students
CREATE TABLE Students (
    SerialNo     INT           IDENTITY(1,1) PRIMARY KEY,
    StudentId    NVARCHAR(50)  NOT NULL UNIQUE,
    SchoolId     NVARCHAR(20)  NOT NULL,
    FullName     NVARCHAR(200) NOT NULL,
    DateOfBirth  DATE          NOT NULL,
    Gender       NVARCHAR(10)  NULL,
    ClassName    NVARCHAR(100) NULL,
    Section      NVARCHAR(50)  NULL,
    PhotoUrl     NVARCHAR(500) NULL,
    IsActive     BIT           NOT NULL DEFAULT 1,
    CreatedAt    DATETIME2     NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Students_Schools FOREIGN KEY (SchoolId) REFERENCES Schools(SchoolId)
);
GO

-- ParentStudents — links one parent to many children
CREATE TABLE ParentStudents (
    Id           INT          IDENTITY(1,1) PRIMARY KEY,
    ParentUserId NVARCHAR(50) NOT NULL,
    StudentId    NVARCHAR(50) NOT NULL,
    IsActive     BIT          NOT NULL DEFAULT 1,
    CreatedAt    DATETIME2    NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_PS_Parent  FOREIGN KEY (ParentUserId) REFERENCES Users(UserId),
    CONSTRAINT FK_PS_Student FOREIGN KEY (StudentId)    REFERENCES Students(StudentId),
    CONSTRAINT UQ_PS         UNIQUE (ParentUserId, StudentId)
);
GO

-- ClassTeachers — links teacher to class
CREATE TABLE ClassTeachers (
    SerialNo  INT           IDENTITY(1,1) PRIMARY KEY,
    TeacherId NVARCHAR(50)  NOT NULL,
    SchoolId  NVARCHAR(20)  NOT NULL,
    ClassName NVARCHAR(100) NOT NULL,
    Section   NVARCHAR(50)  NULL,
    IsActive  BIT           NOT NULL DEFAULT 1,
    CreatedAt DATETIME2     NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_CT_Teacher FOREIGN KEY (TeacherId) REFERENCES Users(UserId),
    CONSTRAINT FK_CT_School  FOREIGN KEY (SchoolId)  REFERENCES Schools(SchoolId)
);
GO

-- Attendance (TEAMMATE A — do not modify structure)
CREATE TABLE Attendance (
    SerialNo       INT           IDENTITY(1,1) PRIMARY KEY,
    StudentId      NVARCHAR(50)  NOT NULL,
    AttendanceDate DATE          NOT NULL,
    Status         NVARCHAR(20)  NOT NULL,
    Mood           NVARCHAR(50)  NULL,
    Notes          NVARCHAR(500) NULL,
    MarkedByUserId NVARCHAR(50)  NOT NULL,
    CreatedAt      DATETIME2     NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Att_Student FOREIGN KEY (StudentId)      REFERENCES Students(StudentId),
    CONSTRAINT FK_Att_Marker  FOREIGN KEY (MarkedByUserId) REFERENCES Users(UserId),
    CONSTRAINT CHK_AttStatus  CHECK (Status IN ('Present','Absent','Leave')),
    CONSTRAINT UQ_Att         UNIQUE (StudentId, AttendanceDate)
);
GO

-- HealthCards (TEAMMATE B — do not modify structure)
CREATE TABLE HealthCards (
    SerialNo    INT           IDENTITY(1,1) PRIMARY KEY,
    StudentId   NVARCHAR(50)  NOT NULL,
    VaccineName NVARCHAR(200) NOT NULL,
    VaccineDate DATE          NULL,
    Status      NVARCHAR(50)  NOT NULL DEFAULT 'Scheduled',
    Notes       NVARCHAR(500) NULL,
    CreatedAt   DATETIME2     NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_HC_Student FOREIGN KEY (StudentId) REFERENCES Students(StudentId),
    CONSTRAINT CHK_HCStatus  CHECK (Status IN ('Done','Scheduled','Upcoming'))
);
GO

-- Notifications
CREATE TABLE Notifications (
    SerialNo INT           IDENTITY(1,1) PRIMARY KEY,
    UserId   NVARCHAR(50)  NOT NULL,
    Title    NVARCHAR(200) NOT NULL,
    Body     NVARCHAR(1000) NOT NULL,
    Type     NVARCHAR(50)  NOT NULL DEFAULT 'General',
    IsRead   BIT           NOT NULL DEFAULT 0,
    SentAt   DATETIME2     NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Notif_User FOREIGN KEY (UserId) REFERENCES Users(UserId)
);
GO

-- PasswordResetTokens
CREATE TABLE PasswordResetTokens (
    SerialNo  INT           IDENTITY(1,1) PRIMARY KEY,
    UserId    NVARCHAR(50)  NOT NULL,
    Token     NVARCHAR(10)  NOT NULL,
    ExpiresAt DATETIME2     NOT NULL,
    IsUsed    BIT           NOT NULL DEFAULT 0,
    CreatedAt DATETIME2     NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_PRT_User FOREIGN KEY (UserId) REFERENCES Users(UserId)
);
GO

-- =====================================================
-- INDEXES
-- =====================================================

CREATE INDEX IX_Users_SchoolId    ON Users(SchoolId);
CREATE INDEX IX_Users_UserType    ON Users(UserType);
CREATE INDEX IX_Students_SchoolId ON Students(SchoolId);
CREATE INDEX IX_Students_DOB      ON Students(DateOfBirth);
CREATE INDEX IX_Students_Class    ON Students(ClassName, Section);
CREATE INDEX IX_PS_Parent         ON ParentStudents(ParentUserId);
CREATE INDEX IX_PS_Student        ON ParentStudents(StudentId);
CREATE INDEX IX_Att_Date          ON Attendance(StudentId, AttendanceDate);
CREATE INDEX IX_Notif_User        ON Notifications(UserId);
GO

-- =====================================================
-- STORED PROCEDURES
-- =====================================================

-- ----------------------------------------------------
-- ID GENERATORS
-- ----------------------------------------------------

CREATE OR ALTER PROCEDURE sp_GenerateSchoolId
    @NewSchoolId NVARCHAR(20) OUTPUT
AS
BEGIN
    DECLARE @Count INT;
    SELECT @Count = COUNT(*) + 1 FROM Schools;
    SET @NewSchoolId = 'SCH-' + CAST(YEAR(GETDATE()) AS NVARCHAR(4)) + '-' + RIGHT('000' + CAST(@Count AS NVARCHAR(10)), 3);
END
GO

CREATE OR ALTER PROCEDURE sp_GenerateUserId
    @UserType  NVARCHAR(20),
    @SchoolId  NVARCHAR(20),
    @NewUserId NVARCHAR(50) OUTPUT
AS
BEGIN
    DECLARE @Prefix NVARCHAR(3);
    DECLARE @Count  INT;

    SET @Prefix = CASE @UserType
        WHEN 'Admin'   THEN 'ADM'
        WHEN 'Teacher' THEN 'TCH'
        WHEN 'Parent'  THEN 'PAR'
        ELSE 'USR'
    END;

    -- Count per type per school so IDs don't clash between roles
    SELECT @Count = COUNT(*) + 1
    FROM Users
    WHERE SchoolId = @SchoolId AND UserType = @UserType;

    SET @NewUserId = @Prefix + '-' + @SchoolId + '-' + RIGHT('000' + CAST(@Count AS NVARCHAR(10)), 3);
END
GO

CREATE OR ALTER PROCEDURE sp_GenerateStudentId
    @SchoolId      NVARCHAR(20),
    @NewStudentId  NVARCHAR(50) OUTPUT
AS
BEGIN
    DECLARE @Count INT;
    SELECT @Count = COUNT(*) + 1 FROM Students WHERE SchoolId = @SchoolId;
    SET @NewStudentId = 'STU-' + @SchoolId + '-' + RIGHT('000' + CAST(@Count AS NVARCHAR(10)), 3);
END
GO

-- ----------------------------------------------------
-- AUTH PROCEDURES
-- ----------------------------------------------------

CREATE OR ALTER PROCEDURE sp_Login
    @UserId   NVARCHAR(50),
    @UserType NVARCHAR(20)
AS
BEGIN
    SELECT
        u.UserId,
        u.SchoolId,
        u.UserType,
        u.FullName,
        u.Email,
        u.Phone,
        u.PasswordHash,
        u.PasswordSalt,
        u.IsActive,
        s.SchoolName
    FROM Users u
    INNER JOIN Schools s ON u.SchoolId = s.SchoolId
    WHERE u.UserId = @UserId
      AND u.UserType = @UserType
      AND u.IsActive = 1;
END
GO

CREATE OR ALTER PROCEDURE sp_SaveOTP
    @UserId NVARCHAR(50),
    @Otp    NVARCHAR(10)
AS
BEGIN
    -- Invalidate all previous unused OTPs for this user
    UPDATE PasswordResetTokens
    SET IsUsed = 1
    WHERE UserId = @UserId AND IsUsed = 0;

    -- Insert new OTP with 5-minute expiry
    INSERT INTO PasswordResetTokens (UserId, Token, ExpiresAt, IsUsed)
    VALUES (@UserId, @Otp, DATEADD(MINUTE, 5, GETDATE()), 0);
END
GO

CREATE OR ALTER PROCEDURE sp_VerifyOTP
    @UserId NVARCHAR(50),
    @Otp    NVARCHAR(10)
AS
BEGIN
    SELECT TOP 1 SerialNo, UserId, Token, ExpiresAt, IsUsed
    FROM PasswordResetTokens
    WHERE UserId   = @UserId
      AND Token    = @Otp
      AND IsUsed   = 0
      AND ExpiresAt > GETDATE();
END
GO

CREATE OR ALTER PROCEDURE sp_ResetPassword
    @UserId      NVARCHAR(50),
    @Otp         NVARCHAR(10),
    @NewHash     NVARCHAR(500),
    @NewSalt     NVARCHAR(500)
AS
BEGIN
    -- Check OTP is still valid
    IF NOT EXISTS (
        SELECT 1 FROM PasswordResetTokens
        WHERE UserId = @UserId AND Token = @Otp AND IsUsed = 0 AND ExpiresAt > GETDATE()
    )
    BEGIN
        RAISERROR('Invalid or expired OTP', 16, 1);
        RETURN;
    END

    -- Update password
    UPDATE Users
    SET PasswordHash = @NewHash,
        PasswordSalt = @NewSalt
    WHERE UserId = @UserId;

    -- Mark OTP as used
    UPDATE PasswordResetTokens
    SET IsUsed = 1
    WHERE UserId = @UserId AND Token = @Otp;
END
GO

CREATE OR ALTER PROCEDURE sp_Logout
    @UserId NVARCHAR(50)
AS
BEGIN
    UPDATE Users SET FCMToken = NULL WHERE UserId = @UserId;
END
GO

-- ----------------------------------------------------
-- USER MANAGEMENT
-- ----------------------------------------------------

CREATE OR ALTER PROCEDURE sp_CreateUser
    @SchoolId    NVARCHAR(20),
    @UserType    NVARCHAR(20),
    @FullName    NVARCHAR(200),
    @Email       NVARCHAR(200),
    @Phone       NVARCHAR(20),
    @PasswordHash NVARCHAR(500),
    @PasswordSalt NVARCHAR(500),
    @NewUserId   NVARCHAR(50) OUTPUT
AS
BEGIN
    -- Check for duplicate email within same school
    IF EXISTS (SELECT 1 FROM Users WHERE Email = @Email AND SchoolId = @SchoolId)
    BEGIN
        RAISERROR('A user with this email already exists in this school.', 16, 1);
        RETURN;
    END

    -- Generate User ID
    EXEC sp_GenerateUserId
        @UserType  = @UserType,
        @SchoolId  = @SchoolId,
        @NewUserId = @NewUserId OUTPUT;

    -- Insert user
    INSERT INTO Users (UserId, SchoolId, UserType, FullName, Email, Phone, PasswordHash, PasswordSalt, FCMToken, IsActive, CreatedAt)
    VALUES (@NewUserId, @SchoolId, @UserType, @FullName, @Email, @Phone, @PasswordHash, @PasswordSalt, NULL, 1, GETDATE());
END
GO

CREATE OR ALTER PROCEDURE sp_GetUsers
    @SchoolId NVARCHAR(20),
    @UserType NVARCHAR(20) = NULL   -- pass NULL to get all types
AS
BEGIN
    SELECT
        u.SerialNo,
        u.UserId,
        u.SchoolId,
        u.UserType,
        u.FullName,
        u.Email,
        u.Phone,
        u.IsActive,
        u.CreatedAt,
        s.SchoolName
    FROM Users u
    INNER JOIN Schools s ON u.SchoolId = s.SchoolId
    WHERE u.SchoolId = @SchoolId
      AND (@UserType IS NULL OR u.UserType = @UserType)
    ORDER BY u.CreatedAt DESC;
END
GO

CREATE OR ALTER PROCEDURE sp_GetUserById
    @UserId NVARCHAR(50)
AS
BEGIN
    SELECT
        u.SerialNo,
        u.UserId,
        u.SchoolId,
        u.UserType,
        u.FullName,
        u.Email,
        u.Phone,
        u.IsActive,
        u.CreatedAt,
        s.SchoolName
    FROM Users u
    INNER JOIN Schools s ON u.SchoolId = s.SchoolId
    WHERE u.UserId = @UserId;
END
GO

CREATE OR ALTER PROCEDURE sp_GetUserProfile
    @UserId NVARCHAR(50)
AS
BEGIN
    -- Base user info + school name
    SELECT
        u.UserId,
        u.SchoolId,
        u.UserType,
        u.FullName,
        u.Email,
        u.Phone,
        u.IsActive,
        u.CreatedAt,
        s.SchoolName,
        -- For teachers: comma-separated assigned classes
        (
            SELECT STRING_AGG(ct.ClassName + ISNULL('-' + ct.Section, ''), ', ')
            FROM ClassTeachers ct
            WHERE ct.TeacherId = u.UserId AND ct.IsActive = 1
        ) AS AssignedClasses,
        -- For parents: comma-separated children names
        (
            SELECT STRING_AGG(st.FullName, ', ')
            FROM ParentStudents ps
            INNER JOIN Students st ON ps.StudentId = st.StudentId
            WHERE ps.ParentUserId = u.UserId AND ps.IsActive = 1
        ) AS ChildrenNames
    FROM Users u
    INNER JOIN Schools s ON u.SchoolId = s.SchoolId
    WHERE u.UserId = @UserId;
END
GO

CREATE OR ALTER PROCEDURE sp_SearchUsers
    @SchoolId   NVARCHAR(20),
    @SearchTerm NVARCHAR(200)
AS
BEGIN
    SELECT
        u.SerialNo,
        u.UserId,
        u.SchoolId,
        u.UserType,
        u.FullName,
        u.Email,
        u.Phone,
        u.IsActive,
        u.CreatedAt
    FROM Users u
    WHERE u.SchoolId = @SchoolId
      AND (
            u.FullName LIKE '%' + @SearchTerm + '%'
         OR u.UserId   LIKE '%' + @SearchTerm + '%'
         OR u.Email    LIKE '%' + @SearchTerm + '%'
      )
    ORDER BY u.FullName;
END
GO

CREATE OR ALTER PROCEDURE sp_DeactivateUser
    @UserId NVARCHAR(50)
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Users WHERE UserId = @UserId)
    BEGIN
        RAISERROR('User not found.', 16, 1);
        RETURN;
    END
    UPDATE Users SET IsActive = 0 WHERE UserId = @UserId;
END
GO

CREATE OR ALTER PROCEDURE sp_AssignTeacherToClass
    @TeacherId NVARCHAR(50),
    @SchoolId  NVARCHAR(20),
    @ClassName NVARCHAR(100),
    @Section   NVARCHAR(50)
AS
BEGIN
    -- If already assigned to this class+section, update IsActive = 1
    IF EXISTS (
        SELECT 1 FROM ClassTeachers
        WHERE TeacherId = @TeacherId AND SchoolId = @SchoolId
          AND ClassName = @ClassName AND (Section = @Section OR (@Section IS NULL AND Section IS NULL))
    )
    BEGIN
        UPDATE ClassTeachers
        SET IsActive = 1
        WHERE TeacherId = @TeacherId AND SchoolId = @SchoolId
          AND ClassName = @ClassName;
    END
    ELSE
    BEGIN
        INSERT INTO ClassTeachers (TeacherId, SchoolId, ClassName, Section, IsActive)
        VALUES (@TeacherId, @SchoolId, @ClassName, @Section, 1);
    END
END
GO

-- ----------------------------------------------------
-- STUDENT MANAGEMENT
-- ----------------------------------------------------

CREATE OR ALTER PROCEDURE sp_RegisterStudent
    @SchoolId   NVARCHAR(20),
    @FullName   NVARCHAR(200),
    @DOB        DATE,
    @Gender     NVARCHAR(10),
    @ClassName  NVARCHAR(100),
    @Section    NVARCHAR(50),
    @StudentId  NVARCHAR(50) OUTPUT
AS
BEGIN
    EXEC sp_GenerateStudentId
        @SchoolId     = @SchoolId,
        @NewStudentId = @StudentId OUTPUT;

    INSERT INTO Students (StudentId, SchoolId, FullName, DateOfBirth, Gender, ClassName, Section, PhotoUrl, IsActive, CreatedAt)
    VALUES (@StudentId, @SchoolId, @FullName, @DOB, @Gender, @ClassName, @Section, NULL, 1, GETDATE());
END
GO

CREATE OR ALTER PROCEDURE sp_GetStudents
    @SchoolId NVARCHAR(20)
AS
BEGIN
    SELECT
        s.SerialNo,
        s.StudentId,
        s.SchoolId,
        s.FullName,
        s.DateOfBirth,
        s.Gender,
        s.ClassName,
        s.Section,
        s.PhotoUrl,
        s.IsActive,
        s.CreatedAt,
        DATEDIFF(YEAR, s.DateOfBirth, GETDATE()) AS Age,
        -- Parent name(s) via ParentStudents
        (
            SELECT STRING_AGG(u.FullName, ', ')
            FROM ParentStudents ps
            INNER JOIN Users u ON ps.ParentUserId = u.UserId
            WHERE ps.StudentId = s.StudentId AND ps.IsActive = 1
        ) AS ParentNames
    FROM Students s
    WHERE s.SchoolId = @SchoolId AND s.IsActive = 1
    ORDER BY s.ClassName, s.Section, s.FullName;
END
GO

CREATE OR ALTER PROCEDURE sp_GetStudentsByClass
    @SchoolId  NVARCHAR(20),
    @ClassName NVARCHAR(100),
    @Section   NVARCHAR(50) = NULL
AS
BEGIN
    SELECT
        s.StudentId,
        s.FullName,
        s.DateOfBirth,
        s.Gender,
        s.ClassName,
        s.Section,
        s.PhotoUrl,
        DATEDIFF(YEAR, s.DateOfBirth, GETDATE()) AS Age
    FROM Students s
    WHERE s.SchoolId  = @SchoolId
      AND s.ClassName = @ClassName
      AND (@Section IS NULL OR s.Section = @Section)
      AND s.IsActive = 1
    ORDER BY s.FullName;
END
GO

CREATE OR ALTER PROCEDURE sp_GetStudentsByTeacher
    @TeacherId NVARCHAR(50)
AS
BEGIN
    DECLARE @SchoolId NVARCHAR(20);
    SELECT @SchoolId = SchoolId FROM Users WHERE UserId = @TeacherId;

    SELECT
        s.StudentId,
        s.FullName,
        s.DateOfBirth,
        s.Gender,
        s.ClassName,
        s.Section,
        s.PhotoUrl,
        DATEDIFF(YEAR, s.DateOfBirth, GETDATE()) AS Age
    FROM Students s
    WHERE s.SchoolId = @SchoolId
      AND s.IsActive = 1
      AND EXISTS (
            SELECT 1 FROM ClassTeachers ct
            WHERE ct.TeacherId = @TeacherId
              AND ct.ClassName = s.ClassName
              AND ct.IsActive  = 1
          )
    ORDER BY s.ClassName, s.FullName;
END
GO

CREATE OR ALTER PROCEDURE sp_GetChildrenByParent
    @ParentUserId NVARCHAR(50)
AS
BEGIN
    SELECT
        s.StudentId,
        s.SchoolId,
        s.FullName,
        s.DateOfBirth,
        s.Gender,
        s.ClassName,
        s.Section,
        s.PhotoUrl,
        s.IsActive,
        DATEDIFF(YEAR, s.DateOfBirth, GETDATE()) AS Age
    FROM ParentStudents ps
    INNER JOIN Students s ON ps.StudentId = s.StudentId
    WHERE ps.ParentUserId = @ParentUserId
      AND ps.IsActive     = 1
      AND s.IsActive      = 1;
END
GO

CREATE OR ALTER PROCEDURE sp_LinkStudentToParent
    @StudentId    NVARCHAR(50),
    @ParentUserId NVARCHAR(50)
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Students WHERE StudentId = @StudentId)
    BEGIN
        RAISERROR('Student not found.', 16, 1); RETURN;
    END
    IF NOT EXISTS (SELECT 1 FROM Users WHERE UserId = @ParentUserId AND UserType = 'Parent')
    BEGIN
        RAISERROR('Parent not found.', 16, 1); RETURN;
    END
    -- If link already exists, just reactivate it
    IF EXISTS (SELECT 1 FROM ParentStudents WHERE ParentUserId = @ParentUserId AND StudentId = @StudentId)
    BEGIN
        UPDATE ParentStudents SET IsActive = 1
        WHERE ParentUserId = @ParentUserId AND StudentId = @StudentId;
    END
    ELSE
    BEGIN
        INSERT INTO ParentStudents (ParentUserId, StudentId, IsActive)
        VALUES (@ParentUserId, @StudentId, 1);
    END
END
GO

-- ----------------------------------------------------
-- SCHOOL INFO
-- ----------------------------------------------------

CREATE OR ALTER PROCEDURE sp_GetSchoolInfo
    @SchoolId NVARCHAR(20)
AS
BEGIN
    SELECT SchoolId, SchoolName, Address, Phone, Email, LogoUrl, CreatedAt
    FROM Schools
    WHERE SchoolId = @SchoolId;
END
GO

CREATE OR ALTER PROCEDURE sp_UpdateSchoolInfo
    @SchoolId  NVARCHAR(20),
    @SchoolName NVARCHAR(200) = NULL,
    @Address   NVARCHAR(500)  = NULL,
    @Phone     NVARCHAR(20)   = NULL,
    @Email     NVARCHAR(200)  = NULL,
    @LogoUrl   NVARCHAR(500)  = NULL
AS
BEGIN
    UPDATE Schools
    SET
        SchoolName = ISNULL(@SchoolName, SchoolName),
        Address    = ISNULL(@Address,    Address),
        Phone      = ISNULL(@Phone,      Phone),
        Email      = ISNULL(@Email,      Email),
        LogoUrl    = ISNULL(@LogoUrl,    LogoUrl)
    WHERE SchoolId = @SchoolId;
END
GO

CREATE OR ALTER PROCEDURE sp_GetSchoolStats
    @SchoolId NVARCHAR(20)
AS
BEGIN
    SELECT
        (SELECT COUNT(*) FROM Users    WHERE SchoolId = @SchoolId AND UserType = 'Teacher' AND IsActive = 1) AS TeacherCount,
        (SELECT COUNT(*) FROM Users    WHERE SchoolId = @SchoolId AND UserType = 'Parent'  AND IsActive = 1) AS ParentCount,
        (SELECT COUNT(*) FROM Students WHERE SchoolId = @SchoolId AND IsActive = 1)                          AS StudentCount;
END
GO

-- ----------------------------------------------------
-- BIRTHDAY PROCEDURES
-- ----------------------------------------------------

CREATE OR ALTER PROCEDURE sp_GetTodayBirthdays
    @SchoolId NVARCHAR(20)
AS
BEGIN
    DECLARE @Today DATE = CAST(GETDATE() AS DATE);

    SELECT
        s.StudentId,
        s.FullName,
        s.DateOfBirth,
        s.ClassName,
        s.Section,
        s.PhotoUrl,
        DATEDIFF(YEAR, s.DateOfBirth, @Today) AS AgeThisYear
    FROM Students s
    WHERE s.SchoolId = @SchoolId
      AND s.IsActive = 1
      AND (
            -- Normal birthday match
            (MONTH(s.DateOfBirth) = MONTH(@Today) AND DAY(s.DateOfBirth) = DAY(@Today))
            OR
            -- Leap year: born Feb 29, celebrate on Feb 28 in non-leap years
            (
                MONTH(s.DateOfBirth) = 2 AND DAY(s.DateOfBirth) = 29
                AND MONTH(@Today) = 2 AND DAY(@Today) = 28
                AND (YEAR(@Today) % 4 <> 0 OR (YEAR(@Today) % 100 = 0 AND YEAR(@Today) % 400 <> 0))
            )
          )
    ORDER BY s.FullName;
END
GO

CREATE OR ALTER PROCEDURE sp_GetUpcomingBirthdaysMonth
    @SchoolId NVARCHAR(20)
AS
BEGIN
    DECLARE @Today DATE = CAST(GETDATE() AS DATE);

    SELECT
        s.StudentId,
        s.FullName,
        s.DateOfBirth,
        s.ClassName,
        s.Section,
        s.PhotoUrl,
        DATEDIFF(YEAR, s.DateOfBirth, @Today) AS AgeThisYear,
        DATEDIFF(DAY, @Today,
            DATEFROMPARTS(YEAR(@Today), MONTH(s.DateOfBirth), DAY(s.DateOfBirth))
        ) AS DaysUntilBirthday
    FROM Students s
    WHERE s.SchoolId = @SchoolId
      AND s.IsActive = 1
      AND MONTH(s.DateOfBirth) = MONTH(@Today)
      AND DAY(s.DateOfBirth)   > DAY(@Today)
    ORDER BY DAY(s.DateOfBirth);
END
GO

CREATE OR ALTER PROCEDURE sp_GetBirthdaysIn3Days
    @SchoolId NVARCHAR(20)
AS
BEGIN
    DECLARE @Today DATE = CAST(GETDATE() AS DATE);

    SELECT
        s.StudentId,
        s.FullName,
        s.DateOfBirth,
        s.ClassName,
        s.Section,
        s.PhotoUrl,
        DATEDIFF(YEAR, s.DateOfBirth, @Today) AS AgeThisYear,
        DATEDIFF(DAY, @Today,
            DATEFROMPARTS(YEAR(@Today), MONTH(s.DateOfBirth), DAY(s.DateOfBirth))
        ) AS DaysUntilBirthday
    FROM Students s
    WHERE s.SchoolId = @SchoolId
      AND s.IsActive = 1
      AND DATEDIFF(DAY, @Today,
            DATEFROMPARTS(YEAR(@Today), MONTH(s.DateOfBirth), DAY(s.DateOfBirth))
          ) BETWEEN 1 AND 3
    ORDER BY DaysUntilBirthday;
END
GO

CREATE OR ALTER PROCEDURE sp_GetMonthBirthdaySummary
    @SchoolId NVARCHAR(20)
AS
BEGIN
    DECLARE @Today DATE = CAST(GETDATE() AS DATE);

    SELECT
        -- Birthdays already passed this month (before today, not including today)
        (
            SELECT COUNT(*) FROM Students
            WHERE SchoolId = @SchoolId AND IsActive = 1
              AND MONTH(DateOfBirth) = MONTH(@Today)
              AND DAY(DateOfBirth)   < DAY(@Today)
        ) AS BirthdaysPassed,

        -- Upcoming birthdays this month (after today, not including today)
        (
            SELECT COUNT(*) FROM Students
            WHERE SchoolId = @SchoolId AND IsActive = 1
              AND MONTH(DateOfBirth) = MONTH(@Today)
              AND DAY(DateOfBirth)   > DAY(@Today)
        ) AS BirthdaysUpcoming,

        -- Total birthdays this month (including today)
        (
            SELECT COUNT(*) FROM Students
            WHERE SchoolId = @SchoolId AND IsActive = 1
              AND MONTH(DateOfBirth) = MONTH(@Today)
        ) AS TotalThisMonth;
END
GO

CREATE OR ALTER PROCEDURE sp_CheckChildBirthday
    @ParentUserId NVARCHAR(50)
AS
BEGIN
    DECLARE @Today DATE = CAST(GETDATE() AS DATE);

    SELECT
        s.StudentId,
        s.FullName AS StudentName,
        s.DateOfBirth,
        DATEDIFF(YEAR, s.DateOfBirth, @Today) AS AgeThisYear,
        CASE
            WHEN MONTH(s.DateOfBirth) = MONTH(@Today)
             AND DAY(s.DateOfBirth)   = DAY(@Today)
            THEN 1 ELSE 0
        END AS HasBirthdayToday,
        DATEDIFF(DAY, @Today,
            DATEFROMPARTS(
                CASE
                    WHEN DATEFROMPARTS(YEAR(@Today), MONTH(s.DateOfBirth), DAY(s.DateOfBirth)) < @Today
                    THEN YEAR(@Today) + 1
                    ELSE YEAR(@Today)
                END,
                MONTH(s.DateOfBirth), DAY(s.DateOfBirth)
            )
        ) AS DaysUntilNextBirthday
    FROM ParentStudents ps
    INNER JOIN Students s ON ps.StudentId = s.StudentId
    WHERE ps.ParentUserId = @ParentUserId
      AND ps.IsActive     = 1
      AND s.IsActive      = 1;
END
GO

-- =====================================================
-- SAMPLE DATA
-- =====================================================
-- All 3 sample users have password: Password@123
-- BCrypt hash below is the real hash for Password@123 (cost 11)
-- =====================================================

DECLARE @SchoolId NVARCHAR(20) = 'SCH-2024-001';

INSERT INTO Schools (SchoolId, SchoolName, Address, Phone, Email, LogoUrl)
VALUES (@SchoolId, 'Little Stars Playschool', '123 Sunshine Street, Mumbai - 400001', '9876543210', 'admin@littlestars.com', NULL);

-- Admin
DECLARE @AdminId NVARCHAR(50);
EXEC sp_CreateUser
    @SchoolId     = @SchoolId,
    @UserType     = 'Admin',
    @FullName     = 'School Admin',
    @Email        = 'admin@littlestars.com',
    @Phone        = '9876543210',
    @PasswordHash = '$2a$11$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
    @PasswordSalt = '$2a$11$92IXUNpkjO0rOQ5byMi.Ye',
    @NewUserId    = @AdminId OUTPUT;

-- Teacher
DECLARE @TeacherId NVARCHAR(50);
EXEC sp_CreateUser
    @SchoolId     = @SchoolId,
    @UserType     = 'Teacher',
    @FullName     = 'Miss Priya Sharma',
    @Email        = 'teacher@littlestars.com',
    @Phone        = '9876543211',
    @PasswordHash = '$2a$11$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
    @PasswordSalt = '$2a$11$92IXUNpkjO0rOQ5byMi.Ye',
    @NewUserId    = @TeacherId OUTPUT;

-- Assign teacher to class
EXEC sp_AssignTeacherToClass
    @TeacherId = @TeacherId,
    @SchoolId  = @SchoolId,
    @ClassName = 'Nursery',
    @Section   = 'A';

-- Parent
DECLARE @ParentId NVARCHAR(50);
EXEC sp_CreateUser
    @SchoolId     = @SchoolId,
    @UserType     = 'Parent',
    @FullName     = 'Rajesh Kumar',
    @Email        = 'parent@littlestars.com',
    @Phone        = '9876543212',
    @PasswordHash = '$2a$11$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
    @PasswordSalt = '$2a$11$92IXUNpkjO0rOQ5byMi.Ye',
    @NewUserId    = @ParentId OUTPUT;

-- Student 1: birthday TODAY (for testing birthday features)
DECLARE @S1 NVARCHAR(50);
EXEC sp_GenerateStudentId @SchoolId = @SchoolId, @NewStudentId = @S1 OUTPUT;
INSERT INTO Students (StudentId, SchoolId, FullName, DateOfBirth, Gender, ClassName, Section, PhotoUrl, IsActive)
VALUES (@S1, @SchoolId, 'Aryan Kumar',
        -- Birthday = today but born in 2020 (so he is ~4 years old)
        DATEFROMPARTS(2020, MONTH(GETDATE()), DAY(GETDATE())),
        'Male', 'Nursery', 'A', NULL, 1);

-- Student 2: birthday in 2 days (for testing upcoming birthday alert)
DECLARE @S2 NVARCHAR(50);
EXEC sp_GenerateStudentId @SchoolId = @SchoolId, @NewStudentId = @S2 OUTPUT;
INSERT INTO Students (StudentId, SchoolId, FullName, DateOfBirth, Gender, ClassName, Section, PhotoUrl, IsActive)
VALUES (@S2, @SchoolId, 'Priya Kumar',
        DATEFROMPARTS(2021, MONTH(DATEADD(DAY,2,GETDATE())), DAY(DATEADD(DAY,2,GETDATE()))),
        'Female', 'Nursery', 'A', NULL, 1);

-- Link both students to parent
EXEC sp_LinkStudentToParent @StudentId = @S1, @ParentUserId = @ParentId;
EXEC sp_LinkStudentToParent @StudentId = @S2, @ParentUserId = @ParentId;

-- =====================================================
-- VERIFY — Run these SELECTs to confirm everything
-- =====================================================

SELECT 'Schools'       AS [Table], * FROM Schools;
SELECT 'Users'         AS [Table], UserId, UserType, FullName, Email, IsActive FROM Users;
SELECT 'Students'      AS [Table], StudentId, FullName, DateOfBirth, ClassName FROM Students;
SELECT 'ParentStudents'AS [Table], * FROM ParentStudents;
SELECT 'ClassTeachers' AS [Table], * FROM ClassTeachers;

-- Quick login test (should return 1 row for Admin)
EXEC sp_Login @UserId = 'ADM-SCH-2024-001-001', @UserType = 'Admin';

-- Quick birthday test
EXEC sp_GetTodayBirthdays @SchoolId = 'SCH-2024-001';

-- Quick stats test
EXEC sp_GetSchoolStats @SchoolId = 'SCH-2024-001';
GO

------------------------------------------------------ UPDATE ADMIN HASH
USE JuniorOSMSDB;
GO

-- Update Admin with the correct hash for "Password@123"
UPDATE Users 
SET PasswordHash = '$2a$11$M539jMz658HaVGH9T2ZYyu5T8TbD.I07L9dvSjy2Zg7q7rQ64RhkO'
WHERE UserId = 'ADM-SCH-2024-001-001';

-- Update Teacher and Parent too just in case
UPDATE Users 
SET PasswordHash = '$2a$11$M539jMz658HaVGH9T2ZYyu5T8TbD.I07L9dvSjy2Zg7q7rQ64RhkO'
WHERE UserType IN ('Teacher', 'Parent');
GO

------------------------------------------------------- ADD TEST DATA
USE JuniorOSMSDB;

-- Add a second teacher
DECLARE @SchoolId NVARCHAR(20) = 'SCH-2024-001';
DECLARE @T2 NVARCHAR(50);
EXEC sp_CreateUser @SchoolId,'Teacher','Mr. Rahul Gupta',
  'rahul@littlestars.com','9876543220',
  '$2a$11$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
  '$2a$11$92IXUNpkjO0rOQ5byMi.Ye',@T2 OUTPUT;
EXEC sp_AssignTeacherToClass @T2,@SchoolId,'LKG','A';

-- Add a second parent
DECLARE @P2 NVARCHAR(50);
EXEC sp_CreateUser @SchoolId,'Parent','Sunita Sharma',
  'sunita@gmail.com','9876543221',
  '$2a$11$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
  '$2a$11$92IXUNpkjO0rOQ5byMi.Ye',@P2 OUTPUT;

-- Add 3 more students
DECLARE @S3 NVARCHAR(50);
EXEC sp_GenerateStudentId @SchoolId,@S3 OUTPUT;
INSERT INTO Students(StudentId,SchoolId,FullName,DateOfBirth,Gender,ClassName,Section,IsActive)
VALUES(@S3,@SchoolId,'Riya Sharma',
  DATEFROMPARTS(2021,MONTH(DATEADD(DAY,3,GETDATE())),DAY(DATEADD(DAY,3,GETDATE()))),
  'Female','LKG','A',1);

DECLARE @S4 NVARCHAR(50);
EXEC sp_GenerateStudentId @SchoolId,@S4 OUTPUT;
INSERT INTO Students(StudentId,SchoolId,FullName,DateOfBirth,Gender,ClassName,Section,IsActive)
VALUES(@S4,@SchoolId,'Rohan Verma',
  DATEFROMPARTS(2020,MONTH(DATEADD(DAY,10,GETDATE())),DAY(DATEADD(DAY,10,GETDATE()))),
  'Male','UKG','B',1);

DECLARE @S5 NVARCHAR(50);
EXEC sp_GenerateStudentId @SchoolId,@S5 OUTPUT;
INSERT INTO Students(StudentId,SchoolId,FullName,DateOfBirth,Gender,ClassName,Section,IsActive)
VALUES(@S5,@SchoolId,'Ananya Patel',
  DATEFROMPARTS(2022,MONTH(GETDATE()),DAY(GETDATE())),
  'Female','Nursery','B',1);

-- Link new students
EXEC sp_LinkStudentToParent @S3,@P2;
EXEC sp_LinkStudentToParent @S4,@P2;

SELECT 'Done! Current data:' AS Status;
SELECT UserType, COUNT(*) AS Count FROM Users 
WHERE SchoolId='SCH-2024-001' GROUP BY UserType;
SELECT COUNT(*) AS StudentCount FROM Students WHERE SchoolId='SCH-2024-001';
GO


--------- ID: ADM-SCH-2024-001-001
--------- Password: Password@123