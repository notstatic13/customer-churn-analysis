# Memo: reducing customer churn
**To:** Retention manager  **Subject:** Where we lose customers and what to test

## Summary
26.5% of 7,043 customers churned (1,869), taking 139,131 in monthly charges (30.5% of the total). We recommend three controlled tests: annual-contract incentives, a first-year onboarding programme, and a tech support trial.

## Findings and actions
| Finding | Evidence | Action to test |
|---|---|---|
| Month-to-month contracts | 42.7% churn; 88.6% of all churners | Incentive to move to an annual contract |
| First year | 47.4% churn; 55.5% of all churners | Onboarding calls at weeks 1, 4 and 12 |
| Internet without tech support | 41.6% churn against 15.2% with it | Free 3-month tech support trial |

Fiber optic on month-to-month is the riskiest contract and internet segment (54.6% churn, 2,128 customers). Ask support to investigate price and service quality; this data cannot say why.

## Estimated impact
Monthly charges kept, from one month's churners, if a given share of the group's churners stayed:

| Group | 5% | 10% | 15% |
|---|---|---|---|
| Month-to-month | 6,042 | 12,085 | 18,127 |
| First year | 3,448 | 6,895 | 10,343 |
| No tech support | 5,535 | 11,071 | 16,606 |

These shares are assumptions, not predictions. The groups overlap, so **do not add the rows**. Incentive and staff costs are not deducted.

## Who to contact
544 current customers have a modelled churn probability of 50% or more (44,181 in monthly charges). The list assigns one first action each: onboarding call (304), annual contract (238), tech support trial (2). The trial count is low because the first two rules take priority.

The model (logistic regression) has ROC AUC 0.845 on test data. At the 50% cut-off it catches 55% of churners and 65% of those it flags do churn. Lowering the cut-off to 30% catches 75% but precision falls to 53%.

## Next steps
Hold out a random control group, run each test for at least 3 months, compare churn and cost, and start recording reasons for leaving.

## Limits
Customers who chose long contracts may already be more loyal, and people who buy tech support may differ in other ways. The tests are needed to show whether these actions cause lower churn.
