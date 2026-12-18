"""Run from the project root: python sql/load_and_run.py"""
import sqlite3, pandas as pd
con = sqlite3.connect(":memory:")
pd.read_csv("data/telco.csv", dtype={"TotalCharges": str}, keep_default_na=False).to_sql("telco", con, index=False)
for q in open("sql/churn_analysis.sql").read().split(";"):
    if "SELECT" in q:
        print("\n" + "\n".join(l for l in q.strip().splitlines() if l.startswith("-- Q")))
        print(pd.read_sql(q, con).to_string(index=False))
