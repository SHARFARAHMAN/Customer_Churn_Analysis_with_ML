-- Total number of customers
SELECT COUNT(*) AS total_customers
FROM churn;

-- Calculate overall churn percentage
SELECT
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(
100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)
/ COUNT(*),2
) AS churn_rate
FROM churn;

-- Identify which contract type has the highest churn
SELECT
Contract,
COUNT(*) AS customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned,
ROUND(
100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)
/ COUNT(*),2
) AS churn_rate
FROM churn
GROUP BY Contract
ORDER BY churn_rate DESC;

-- Compare monthly charges of churned vs retained customers
SELECT
    Churn,
    ROUND(AVG(CAST(MonthlyCharges AS NUMERIC)), 2) AS avg_monthly_charge
FROM churn
GROUP BY Churn;

-- Compare average customer tenure
SELECT
Churn,
ROUND(AVG(Tenure),2) AS average_tenure
FROM churn
GROUP BY Churn;

-- Churn by payment method
SELECT
PaymentMethod,
COUNT(*) AS customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned,
ROUND(
100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)
/ COUNT(*),2
) AS churn_rate
FROM churn
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;

-- Segment customers based on tenure
SELECT
CASE
WHEN Tenure < 12 THEN 'New Customer'
WHEN Tenure BETWEEN 12 AND 36 THEN 'Growing Customer'
ELSE 'Loyal Customer'
END AS customer_segment,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM churn
GROUP BY customer_segment
ORDER BY total_customers DESC;

-- Rank customers by lifetime revenue
SELECT
customerID,
TotalCharges,
RANK() OVER(
ORDER BY TotalCharges DESC
) AS revenue_rank
FROM churn
LIMIT 20;

-- Contract-wise churn summary using a CTE
WITH contract_summary AS (
SELECT
Contract,
COUNT(*) AS customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned
FROM churn
GROUP BY Contract
)
SELECT
Contract,
customers,
churned,
ROUND(
100.0 * churned / customers,
2
) AS churn_rate
FROM contract_summary
ORDER BY churn_rate DESC;

-- Identify customers who are likely to churn
SELECT
customerID,
Contract,
InternetService,
PaymentMethod,
MonthlyCharges,
Tenure
FROM churn
WHERE
Contract = 'Month-to-month'
AND MonthlyCharges::NUMERIC > 70
AND Tenure < 12
ORDER BY MonthlyCharges DESC;