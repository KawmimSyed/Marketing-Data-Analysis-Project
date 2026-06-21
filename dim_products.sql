-- Query to view the product table
SELECT * FROM dbo.products

-- Categorising products based on their price
SELECT
	ProductID,
	ProductName,
	Price,
	CASE -- Case statements used as conditions to categorise prices in brackets
		WHEN Price < 150 THEN 'Low Cost'
		WHEN Price BETWEEN 150 AND 300 THEN 'Medium Cost'
		WHEN Price > 300 THEN 'High Cost'
	END AS PriceCategory
FROM
	dbo.products