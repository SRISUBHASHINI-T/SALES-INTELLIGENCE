USE sales_project;

-- Handle missing Region Manager
UPDATE sales_raw_data
SET Region_Manager = 'Unknown'
WHERE Region_Manager IS NULL;

-- Identify duplicate records
SELECT Order_ID, COUNT(*)
FROM sales_project
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- Analyze negative profit cases
SELECT *
FROM sales_project
WHERE Profit < 0;