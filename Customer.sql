SELECT * FROM customerchurn ;

-- Churn Percentage

SELECT 
COUNT(*)*100/(SELECT COUNT(*) FROM customerchurn)
AS Churn_Percentage
FROM customerchurn
WHERE Churn='Yes';

-- Plan-wise Churn

SELECT Plan,COUNT(*) AS customerchurn
FROM customerchurn
WHERE Churn='Yes'
GROUP BY Plan;

-- High Riske Customers

SELECT *
FROM customerchurn
WHERE Tenure < 12
AND Churn='Yes';