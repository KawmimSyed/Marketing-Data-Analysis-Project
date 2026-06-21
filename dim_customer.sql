-- Query to view the customer table
SELECT * FROM dbo.customers

-- Joining customers with geography table to add location data
-- First viewing Geography table
SELECT * FROM dbo.geography

SELECT
	cus.CustomerID,
	cus.CustomerName,
	cus.Email,
	cus.Gender,
	cus.Age,
	geo.Country,
	geo.City
FROM
	dbo.customers as cus
LEFT JOIN dbo.geography as geo  -- Left join used to join geography table to the customers table
ON cus.GeographyID = geo.GeographyID