-- Query to view the customer journey
SELECT * FROM dbo.customer_journey;

-- Using Common Table Expression (CTE) to identify duplicate rows
WITH DuplicateCTE AS (
	SELECT *,
			ROW_NUMBER() OVER (
				PARTITION BY CustomerID, ProductID, VisitDate, Stage, Action
				ORDER BY JourneyID
			) AS RowNum
	FROM dbo.customer_journey
)

-- Getting table to identify duplicates (verification query)
SELECT * FROM DuplicateCTE WHERE RowNum > 1;

-- Cleaning data
SELECT
	JourneyID,
	CustomerID,
	ProductID,
	FORMAT(VisitDate, 'dd-MM-yyyy') AS VisitDate,
	UPPER(REPLACE(Stage, 'Productpage', 'Product Page')) AS Stage,
	Action,
	COALESCE(Duration, AvgDuration) AS Duration
	/* 
		COALESCE handles null functions. 
		It does this by replacing missing durations with the average durations calculated in the sub query
	*/
FROM
	(
	-- This subquery was created to clean the data
		SELECT
			JourneyID,
			CustomerID,
			ProductID,
			VisitDate,
			UPPER(REPLACE(Stage, 'Productpage', 'Product Page')) AS Stage,
			Action,
			Duration,
			AVG(Duration) OVER (PARTITION BY VisitDate) AS AvgDuration,
			/* 
				The line above calcluates the avereage duration per date
				OVER ensures a result occurs across a specific set of rows and not for the whole table
				PARTITION splits VisitDate into buckets, so a result will be calculated for each bucket
			*/
			ROW_NUMBER() OVER (
				PARTITION BY CustomerID, ProductID, VisitDate, Stage, Action
				ORDER BY JourneyID
			) AS RowNum
			/*
				The lines above will assign a row number for each row within the partition to identify duplicates
				ROW_NUMBER() assigns an integer to every row in the group
				PARTITION BY groups the rows based on the mentioned columns
					- The counter will look at the rows where all the mnetioned rows are indentical
					- If a customer performs the same action on the same day for the same product, they are grouped together
					- As soon as one of these values changes, the counter resets to 1
				ORDER BY orders the rows within the partition (usually a unique idenitfier like ID)
			*/
		FROM dbo.customer_journey
	) AS SubQuery
	WHERE
		RowNum = 1;

