SELECT 
    COUNT(*) AS Total_Customers,
    SUM(Exited) AS Total_Churned,
    ROUND(SUM(Exited) * 100.0 / COUNT(*), 2) AS Churn_Rate_Percent 
FROM churn_model;

SELECT 
    Geography,
    COUNT(*) AS Total_Customers,
    SUM(Exited) AS Churned,
    ROUND(SUM(Exited) * 100.0 / COUNT(*), 2) AS Churn_Rate_Percent
FROM churn_model
GROUP BY Geography
ORDER BY Churn_Rate_Percent DESC;



SELECT 
    Gender,
    COUNT(*) AS Total_Customers,
    SUM(Exited) AS Churned,
    ROUND(SUM(Exited) * 100.0 / COUNT(*), 2) AS Churn_Rate_Percent
FROM churn_model
GROUP BY Gender
ORDER BY Churn_Rate_Percent DESC;




SELECT 
    CASE 
        WHEN Age BETWEEN 18 AND 29 THEN '18-29'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        WHEN Age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+' 
    END AS Age_Group,
    COUNT(*) AS Total_Customers,
    SUM(Exited) AS Churned,
    ROUND(SUM(Exited) * 100.0 / COUNT(*), 2) AS Churn_Rate_Percent
FROM churn_model
GROUP BY Age_Group
ORDER BY Churn_Rate_Percent DESC;


SELECT 
    NumOfProducts,
    COUNT(*) AS Total_Customers,
    SUM(Exited) AS Churned,
    ROUND(SUM(Exited) * 100.0 / COUNT(*), 2) AS Churn_Rate_Percent
FROM churn_model
GROUP BY NumOfProducts
ORDER BY NumOfProducts;


SELECT 
    CASE WHEN IsActiveMember = 1 
        THEN 'Active' 
        ELSE 'Inactive' 
    END AS Member_Status,
    COUNT(*) AS Total_Customers,
    SUM(Exited) AS Churned,
    ROUND(SUM(Exited) * 100.0 / COUNT(*), 2) AS Churn_Rate_Percent
FROM churn_model
GROUP BY IsActiveMember
ORDER BY Churn_Rate_Percent DESC;


SELECT 
    CASE WHEN Exited = 1 
        THEN 'Churned' 
        ELSE 'Stayed' 
    END AS Customer_Status,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Balance), 2) AS Avg_Balance,
    ROUND(AVG(CreditScore), 2) AS Avg_CreditScore,
    ROUND(AVG(Age), 2) AS Avg_Age
FROM churn_model
GROUP BY Exited;



SELECT 
    CustomerId,
    Geography,
    Gender,
    Age,
    Balance,
    NumOfProducts,
    CreditScore
FROM churn_model
WHERE Exited = 1 
    AND Balance > 100000
ORDER BY Balance DESC
LIMIT 10;






