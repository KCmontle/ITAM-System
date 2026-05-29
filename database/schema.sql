-- ITAM Enterprise Database Schema

-- Users table
CREATE TABLE Users (
  UserID INT PRIMARY KEY,
  FullName VARCHAR(100),
  Email VARCHAR(100),
  DepartmentID INT
);

-- Departments table
CREATE TABLE Departments (
  DepartmentID INT PRIMARY KEY,
  DepartmentName VARCHAR(100)
);

-- Assets table
CREATE TABLE Assets (
  AssetID INT PRIMARY KEY,
  AssetName VARCHAR(100),
  AssetType VARCHAR(50),
  SerialNumber VARCHAR(100),
  PurchaseDate DATE,
  DepartmentID INT
);

-- Asset Assigments (HIstory tracking)
CREATE TABLE AssetAssignments (
  AssignmentID INT PRIMARY KEY,
  AssetID INT,
  UserID INT,
  AssignmentDate DATE,
  ReturnedDate DATE,
  FOREIGN KEY (AssetID) REFERENCES Assets(AssetID),
  FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
  
