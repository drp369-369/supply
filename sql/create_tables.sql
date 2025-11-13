CREATE DATABASE supply_chain_db;
USE supply_chain_db;
SET GLOBAL local_infile = 1;

DROP TABLE IF EXISTS supply_chain;
CREATE TABLE supply_chain (
    ProductType VARCHAR(50),
    SKU VARCHAR(50) PRIMARY KEY,
    Price DECIMAL(10,2),
    Availability INT,
    ProductsSold INT,
    Revenue DECIMAL(12,2),
    CustomerDemographics VARCHAR(50),
    StockLevels INT,
    LeadTimes INT,
    OrderQuantities INT,
    ShippingTimes INT,
    ShippingCarriers VARCHAR(50),
    ShippingCosts DECIMAL(12,2),
    SupplierName VARCHAR(100),
    Location VARCHAR(100),
    SupplierLeadTime INT,
    ProductionVolumes INT,
    ManufacturingLeadTime INT,
    ManufacturingCosts DECIMAL(12,2),
    InspectionResults VARCHAR(50),
    DefectRates DECIMAL(10,4),
    TransportationModes VARCHAR(50),
    Routes VARCHAR(50),
    TotalCosts DECIMAL(12,2)
);
