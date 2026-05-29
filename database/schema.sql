-- ITAM Database Schema

CREATE TABLE Assets (
  AssetID INT PRIMARY KEY,
  AssetName VARCHAR(100),
  AssetType VARCHAR(50),
  SerialNumber VARCHAR(100),
  Status VARCHAR(50),
  AssignedTo VARCHAR(100),
  PurchaseDate DATE
);
