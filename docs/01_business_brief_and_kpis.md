# Business brief: customer churn
**Problem.** The company is losing customers (26.5% churn in the snapshot) and needs to know who leaves, what is associated with leaving, and what to do.

**Objectives.** Identify the top 3 churn drivers, propose 3 retention actions, and give the retention team a list of customers to contact.

**Stakeholders.** Retention manager (owner, uses the list); customer support lead (onboarding, tech support); finance (revenue impact, incentive cost); marketing (offers).

**Success measures (hypothetical).** Baseline 26.5%, taken as last-month churn. Target: 2 percentage points lower for the same customer mix within 6 months of launch, measured against a control group.

**In scope.** Analysis, dashboard, recommendations, backlog. **Out of scope.** Running campaigns, pricing changes, live scoring.

**Assumptions.** `Churn = Yes` means the customer left in the last month; charges are monthly USD.

**Risks.** One snapshot, so no trend or seasonality. Associations are not proof of cause. No churn reasons, complaints or competitor data.

## KPI specification
| KPI | Definition | Baseline | Owner |
|---|---|---|---|
| Churn rate | Churned ÷ all customers in the snapshot | 26.54% | Retention manager |
| Retention rate | 1 − churn rate | 73.46% | Retention manager |
| Average tenure | Mean tenure in months, all customers | 32.4 | Marketing |
| Monthly revenue at risk | Sum of monthly charges of churned customers (already lost) | 139,131 (30.5% of 456,117) | Finance |
| Customer lifetime value (rough) | Mean total billed to date per customer; revenue, not profit, and not a forecast | 2,280 | Finance |
