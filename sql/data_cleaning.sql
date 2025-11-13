USE supply_chain_db;
SET SQL_SAFE_UPDATES = 0;

-- Backup table
DROP TABLE IF EXISTS supply_chain_backup;
CREATE TABLE supply_chain_backup AS SELECT * FROM supply_chain;

-- Remove duplicates by keeping one row per SKU
DROP TABLE IF EXISTS supply_chain_dedup;
CREATE TABLE supply_chain_dedup AS
SELECT * FROM supply_chain
WHERE SKU IS NOT NULL AND TRIM(SKU) <> ''
GROUP BY SKU;

TRUNCATE TABLE supply_chain;
INSERT INTO supply_chain SELECT * FROM supply_chain_dedup;
DROP TABLE supply_chain_dedup;

-- Fix negative values
UPDATE supply_chain SET Price = NULL WHERE Price < 0;
UPDATE supply_chain SET StockLevels = 0 WHERE StockLevels < 0;
UPDATE supply_chain SET ProductsSold = 0 WHERE ProductsSold < 0;
UPDATE supply_chain SET TotalCosts = 0 WHERE TotalCosts < 0;

-- Replace NULLs
UPDATE supply_chain SET ProductsSold = 0 WHERE ProductsSold IS NULL;
UPDATE supply_chain SET StockLevels = 0 WHERE StockLevels IS NULL;

-- Standardize text values
UPDATE supply_chain 
SET CustomerDemographics = UPPER(TRIM(CustomerDemographics))
WHERE CustomerDemographics IS NOT NULL;

UPDATE supply_chain 
SET InspectionResults = UPPER(TRIM(InspectionResults))
WHERE InspectionResults IS NOT NULL;

-- Remove rows with missing SKU
DELETE FROM supply_chain WHERE SKU IS NULL OR TRIM(SKU) = '';

-- Cap outlier prices
UPDATE supply_chain SET Price = NULL WHERE Price > 1000000;

SELECT COUNT(*) AS total_rows FROM supply_chain;
SELECT COUNT(*) AS null_sku FROM supply_chain WHERE SKU IS NULL OR TRIM(SKU)='';
SELECT AVG(DefectRates) AS avg_defect FROM supply_chain;
SELECT MIN(Price) AS min_price, MAX(Price) AS max_price FROM supply_chain;
