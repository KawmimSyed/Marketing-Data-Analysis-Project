-- Query to view the engagement table
SELECT EngagementDate FROM dbo.engagement_data

-- Clean up and normalise data
SELECT
	EngagementID,
	ContentID,
	CampaignID,
	ProductID,
	UPPER(REPLACE(ContentType, 'Socialmedia', 'Social Media')) AS ContentType, -- made data uppercase and normalised social media
	Likes,
	FORMAT(EngagementDate, 'dd-MM-yyyy') as EngagementDate, 
	-- The function above makes the date into dd-MM-yyyy format

	SUBSTRING(ViewsClicksCombined, 1, CHARINDEX('-', ViewsClicksCombined) - 1) AS Views,
	/* The function above targets the column metioned, begins at the start of the string, finds the -, and ends before the chosen delimeter
	   It extracts the content between the parameters and applies it to a new column called Views */

	SUBSTRING(ViewsClicksCombined, CHARINDEX('-', ViewsClicksCombined) + 1, LEN(ViewsClicksCombined)) AS Clicks
	/* The function above targets the column metioned, finds the -, begins at the character after the delimiter and end of the string.
	   It extracts the content between the parameters and applies it to a new column called Clicks */

FROM
	dbo.engagement_data

WHERE
	ContentType != 'Newsletter' -- we don't want newsletters