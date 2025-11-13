-- sql/transformations.sql
USE supply_chain_db;

-- 1) Inventory metrics
SELECT 
  SKU,
  ProductType,
  StockLevels,
  ProductsSold,
  Price,
  CASE WHEN ProductsSold > 0 THEN (StockLevels / (ProductsSold/30.0)) ELSE NULL END AS DaysInventoryRemaining,
  (StockLevels * Price) AS InventoryValue
FROM supply_chain;

-- 2) Order fulfillment
SELECT
  SKU,
  OrderQuantities,
  ShippingTimes,
  LeadTimes,
  IF(ShippingTimes <= LeadTimes,'Yes','No') AS OnTimeDelivery,
  ShippingCarriers
FROM supply_chain;

-- 3) Supplier performance (grouped)
SELECT
  SupplierName,
  COUNT(*) AS ItemsSupplied,
  AVG(SupplierLeadTime) AS AvgDeliveryTime,
  AVG(DefectRates) AS AvgDefectRate,
  SUM(ManufacturingCosts) AS TotalSupplierCost
FROM supply_chain
GROUP BY SupplierName;

-- 4) Transportation metrics
SELECT
  ShippingCarriers,
  TransportationModes,
  Routes,
  AVG(ShippingTimes) AS AvgTransitTime,
  SUM(TotalCosts) AS TransitCost
FROM supply_chain
GROUP BY ShippingCarriers, TransportationModes, Routes;

-- 5) Cost metrics by product type
SELECT
  ProductType,
  SUM(TotalCosts) AS TotalCost
FROM supply_chain
GROUP BY ProductType;
