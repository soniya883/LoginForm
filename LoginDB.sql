IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'LoginDB')
CREATE DATABASE LoginDB;
GO
USE LoginDB;
GO

IF OBJECT_ID('dbo.Users','U') IS NULL
CREATE TABLE dbo.Users (
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) UNIQUE NOT NULL,
    PasswordHash NVARCHAR(255) NOT NULL,
    Email NVARCHAR(100) NULL,
    CreatedDate DATETIME DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1,
    IsLocked BIT DEFAULT 0,
    FailedAttempts INT DEFAULT 0
);
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Users WHERE Username='admin')
INSERT INTO dbo.Users (Username, PasswordHash, Email, CreatedDate, IsActive, IsLocked, FailedAttempts)
VALUES ('admin','8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918','admin@test.com',GETDATE(),1,0,0);

IF NOT EXISTS (SELECT 1 FROM dbo.Users WHERE Username='soniya')
INSERT INTO dbo.Users (Username, PasswordHash, Email, CreatedDate, IsActive, IsLocked, FailedAttempts)
VALUES ('soniya','84d961568a65073a3bcf0eb216b2a576c23f42e1a04920a8ad3f178ea36afcb7','soniya@test.com',GETDATE(),1,0,0);
GO