# Build the dashboard (Power BI Desktop)
1. Get data > Text/CSV: load `churn_clean.csv` and `high_risk_customers.csv`. Check number columns are numeric.
2. Relate the two tables on `customerID` (one to one).
3. Add each line of `measures.dax` as a New measure. Format the two rates as percentages.
4. Sort `TenureBand` in order 0-12, 13-24, 25+.

**Page 1, Executive overview.** Cards: Total Customers, Churn Rate, Revenue At Risk, Average Tenure. Column chart: Churn Rate by TenureBand.

**Page 2, Churn drivers.** Bar charts of Churn Rate by Contract, InternetService, PaymentMethod, TechSupport. Slicers: Contract, InternetService, SeniorCitizen.

**Page 3, At-risk customers.** Cards: High Risk Customers, High Risk Monthly Charges. Table: every column of `high_risk_customers`, sorted by ChurnProbability.

**Check values with no filters:** 7,043 customers; 26.54%; 139,130.85; 32.4 months; 544 high risk; 44,180.75.
