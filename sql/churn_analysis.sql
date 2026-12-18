-- SQLite. Table "telco" is loaded by sql/load_and_run.py

-- Q0. Data quality: how many TotalCharges values are blank, and who are they?
SELECT COUNT(*) AS blank_total_charges, MIN(tenure) AS min_tenure, MAX(tenure) AS max_tenure
FROM telco WHERE TRIM(TotalCharges) = '';

-- Q0b. Data quality: are customer IDs unique?
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT customerID) AS unique_ids FROM telco;

-- Q1. What is the overall churn rate?
SELECT COUNT(*) AS customers, SUM(Churn='Yes') AS churned,
       ROUND(100.0*AVG(Churn='Yes'),2) AS churn_pct FROM telco;

-- Q2. Does churn differ by contract type?
SELECT Contract, COUNT(*) AS customers, ROUND(100.0*AVG(Churn='Yes'),1) AS churn_pct
FROM telco GROUP BY Contract ORDER BY churn_pct DESC;

-- Q3. Does churn differ by payment method?
SELECT PaymentMethod, COUNT(*) AS customers, ROUND(100.0*AVG(Churn='Yes'),1) AS churn_pct
FROM telco GROUP BY PaymentMethod ORDER BY churn_pct DESC;

-- Q4. Does churn differ by internet service?
SELECT InternetService, COUNT(*) AS customers, ROUND(100.0*AVG(Churn='Yes'),1) AS churn_pct
FROM telco GROUP BY InternetService ORDER BY churn_pct DESC;

-- Q5. When in the customer lifecycle do people leave?
SELECT CASE WHEN tenure <= 12 THEN '0-12' WHEN tenure <= 24 THEN '13-24' ELSE '25+' END AS tenure_band,
       COUNT(*) AS customers, ROUND(100.0*AVG(Churn='Yes'),1) AS churn_pct
FROM telco GROUP BY tenure_band ORDER BY MIN(tenure);

-- Q6. How much monthly revenue did churned customers represent?
SELECT ROUND(SUM(CASE WHEN Churn='Yes' THEN MonthlyCharges ELSE 0 END),2) AS churned_monthly_revenue,
       ROUND(SUM(MonthlyCharges),2) AS total_monthly_revenue,
       ROUND(100.0*SUM(CASE WHEN Churn='Yes' THEN MonthlyCharges ELSE 0 END)/SUM(MonthlyCharges),1) AS pct
FROM telco;

-- Q7. Among internet customers, do those with tech support churn less?
SELECT TechSupport, COUNT(*) AS customers, ROUND(100.0*AVG(Churn='Yes'),1) AS churn_pct
FROM telco WHERE InternetService <> 'No' GROUP BY TechSupport;

-- Q8. Among internet customers, do those with online security churn less?
SELECT OnlineSecurity, COUNT(*) AS customers, ROUND(100.0*AVG(Churn='Yes'),1) AS churn_pct
FROM telco WHERE InternetService <> 'No' GROUP BY OnlineSecurity;

-- Q9. Which contract + internet segments have the highest churn? (window function)
WITH seg AS (
  SELECT Contract, InternetService, COUNT(*) AS customers,
         ROUND(100.0*AVG(Churn='Yes'),1) AS churn_pct
  FROM telco GROUP BY Contract, InternetService)
SELECT RANK() OVER (ORDER BY churn_pct DESC) AS risk_rank, * FROM seg ORDER BY risk_rank;
