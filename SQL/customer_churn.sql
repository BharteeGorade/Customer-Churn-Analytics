-- Create Database
CREATE DATABASE customer_churn_db;

-- Use Database
USE customer_churn_db;

RENAME TABLE `wa_fn-usec_-telco-customer-churn`
TO customer_churn;

-- Total Customers
SELECT COUNT(*) AS Total_Customers
FROM customer_churn;

-- Churned Customers
SELECT COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn = 'Yes';

-- View Complete Dataset
SELECT *
FROM customer_churn;

-- Active Customers
SELECT COUNT(*) AS Active_Customers
FROM customer_churn
WHERE Churn = 'No';

-- Churn Rate
SELECT ROUND(
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
    2
) AS Churn_Rate
FROM customer_churn;

-- Churn by Gender
SELECT Gender,
       COUNT(*) AS Customers
FROM customer_churn
WHERE Churn = 'Yes'
GROUP BY Gender;

-- Churn by Contract
SELECT Contract,
       COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn = 'Yes'
GROUP BY Contract
ORDER BY Churned_Customers DESC;

-- Churn by Payment Method
SELECT PaymentMethod,
       COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn = 'Yes'
GROUP BY PaymentMethod
ORDER BY Churned_Customers DESC;

-- Churn by Internet Service
SELECT InternetService,
       COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn = 'Yes'
GROUP BY InternetService
ORDER BY Churned_Customers DESC;

-- Average Monthly Charges
SELECT ROUND(AVG(MonthlyCharges), 2) AS Avg_Monthly_Charges
FROM customer_churn;

-- Average Customer Tenure
SELECT ROUND(AVG(Tenure), 2) AS Avg_Tenure
FROM customer_churn;

-- Average Monthly Charges by Churn Status
SELECT Churn,
       ROUND(AVG(MonthlyCharges), 2) AS Avg_Monthly_Charges
FROM customer_churn
GROUP BY Churn;

-- Senior Citizen Distribution
SELECT SeniorCitizen,
       COUNT(*) AS Customers
FROM customer_churn
GROUP BY SeniorCitizen;

-- customer by contract
SELECT Contract, COUNT(*) AS total_customers
FROM customer_churn
GROUP BY contract;

-- customer by internet services
SELECT internetservice, COUNT(*) AS total_customers
FROM customer_churn
GROUP BY internetservice;

-- Customers by payment method
SELECT paymentmethod, COUNT(*) AS total_customers
FROM customer_churn
GROUP BY paymentmethod;

-- Churn by Dependents
SELECT dependents, COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes'
GROUP BY dependents;

-- churn by partner
SELECT partner, COUNT(*) AS churned_customers
FROM customer_churn 
WHERE churn = 'Yes'
GROUP BY partner;

-- Churn by Senior Citizen
SELECT seniorcitizen, COUNT(*) AS churned_customers
FROM customer_churn			
where churn = 'Yes'
GROUP BY seniorcitizen;

-- Top 10 Highest Paying Customers
SELECT customerid, monthlycharges
FROM customer_churn
ORDER BY monthlycharges DESC
LIMIT 10;

-- Internet Service-wise Average Charges
SELECT internetservice, ROUND(AVG(monthlycharges),2) AS Avg_Monthly_Charges
FROM customer_churn
GROUP BY internetservice;

-- Average Monthly Charges by Contract
SELECT Contract, ROUND(AVG(MonthlyCharges),2) AS Avg_Monthly_Charges
FROM customer_churn
GROUP BY Contract;

-- Lowest Customer Tenure
SELECT MIN(Tenure) AS Lowest_Tenure
FROM customer_churn;

-- Highest Customer Tenure
SELECT MAX(Tenure) AS highest_tenure
FROM customer_churn;

-- LOWEST monthly charges
SELECT MIN(monthlycharges) AS lowest_monthly_charges
FROM customer_churn;

-- Highest Monthly Charges
SELECT MAX(monthlycharges) AS Highest_Monthly_Charges
FROM customer_churn;

-- Churn Percentage by Contract Type
SELECT Contract,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS Churn_Rate_Percentage
FROM customer_churn
GROUP BY Contract
ORDER BY Churn_Rate_Percentage DESC;

-- Churn Rate by Tenure Group
SELECT
CASE
WHEN Tenure<=12 THEN '0-1 Year'
WHEN Tenure BETWEEN 13 AND 36 THEN '1-3 Years'
ELSE '3+ Years'
END AS Tenure_Group,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers
FROM customer_churn
GROUP BY Tenure_Group;

-- High Monthly Charges Customers Who Churned
SELECT CustomerID,
MonthlyCharges,
Tenure,
Contract
FROM customer_churn
WHERE Churn='Yes'
ORDER BY MonthlyCharges DESC
LIMIT 10;

-- Revenue Loss Due To Churn
SELECT ROUND(SUM(MonthlyCharges),2) AS Revenue_Lost
FROM customer_churn
WHERE Churn='Yes';

-- Churn by Multiple Services
SELECT InternetService,
OnlineSecurity,
TechSupport,
COUNT(*) AS Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers
FROM customer_churn
GROUP BY InternetService,OnlineSecurity,TechSupport;

-- High Risk Customers Identification
SELECT CustomerID,
Tenure,
MonthlyCharges,
Contract,
PaymentMethod
FROM customer_churn
WHERE Churn='Yes'
AND Tenure<12
AND MonthlyCharges>(SELECT AVG(MonthlyCharges) FROM customer_churn);

-- Customer Lifetime Value Estimate
SELECT CustomerID,
ROUND(MonthlyCharges*Tenure,2) AS Estimated_Revenue
FROM customer_churn
ORDER BY Estimated_Revenue DESC
LIMIT 10;


-- Churn Summary Report
SELECT Churn,
COUNT(*) AS Customers,
ROUND(AVG(Tenure),2) AS Avg_Tenure,
ROUND(AVG(MonthlyCharges),2) AS Avg_MonthlyCharges
FROM customer_churn
GROUP BY Churn;


-- 1. CTE (Common Table Expression)
WITH High_Value_Customers AS (
    SELECT
        CustomerID,
        MonthlyCharges,
        Tenure
    FROM customer_churn
    WHERE MonthlyCharges > 80
)
SELECT *
FROM High_Value_Customers;

-- 2. Window Function - RANK()
SELECT
    CustomerID,
    MonthlyCharges,
    RANK() OVER (ORDER BY MonthlyCharges DESC) AS Customer_Rank
FROM customer_churn;

-- 3. Window Function - DENSE_RANK()
SELECT
    CustomerID,
    MonthlyCharges,
    DENSE_RANK() OVER (ORDER BY MonthlyCharges DESC) AS Densee_Rank
FROM customer_churn;

-- 4. Create View
CREATE VIEW churn_summary AS
SELECT
    Contract,
    COUNT(*) AS Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned
FROM customer_churn
GROUP BY Contract;

-- View Data
SELECT *
FROM churn_summary;

-- 5. Stored Procedure
DELIMITER //

CREATE PROCEDURE GetCustomerByContract(IN contract_name VARCHAR(50))
BEGIN
    SELECT *
    FROM customer_churn
    WHERE Contract = contract_name;
END //

DELIMITER ;

-- Execute Stored Procedure
CALL GetCustomerByContract('Month-to-month');

-- 6. Performance Optimization (Indexes)
CREATE INDEX idx_contract
ON customer_churn(Contract);

CREATE INDEX idx_churn
ON customer_churn(Churn);

CREATE INDEX idx_customer
ON customer_churn(CustomerID);