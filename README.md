# Customer churn analysis

Analysed churn in a public telecom dataset, identified the main drivers, and proposed retention actions with estimated revenue impact.

*Public IBM Telco sample data. The business scenario is fictional; currency is assumed to be USD.*

## Top findings
1. Month-to-month customers churn at 42.7%, against 11.3% (one year) and 2.8% (two year).
2. Customers in their first 12 months churn at 47.4%, against 14.0% after 24 months.
3. Fiber optic customers churn at 41.9%, against 19.0% for DSL.

## Contents
- `docs/` business brief and KPI specification, recommendation memo, dashboard user guide
- `sql/` queries and runner (`python sql/load_and_run.py`)
- `notebooks/` cleaning, analysis and model, with outputs
- `powerbi/` data exports, DAX measures, build guide
- `jira/` epic and stories, plus CSV for import

## To reproduce
`pip install pandas scikit-learn matplotlib jupyter`, then run the notebook from `notebooks/`.

Data source: github.com/IBM/telco-customer-churn-on-icp4d (repository licensed Apache 2.0).
