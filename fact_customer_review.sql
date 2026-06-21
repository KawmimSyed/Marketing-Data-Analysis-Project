-- The pruporse of this tab is to remove unecessary whitespaces from the customer review table
-- more specifically the ReviewText column

-- Query to view the customer reviews table
SELECT * FROM dbo.customer_reviews

-- Removing whitespaces
SELECT
	ReviewID,
	CustomerID,
	ProductID,
	ReviewDate,
	Rating,
	REPLACE(ReviewText, '  ', ' ') as Reviews -- ensures all double spaces becomes single spaces
FROM
	dbo.customer_reviews