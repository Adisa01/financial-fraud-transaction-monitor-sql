# Financial Fraud & High-Risk Transaction Monitor

## Business Problem
Financial institutions need automated rules to catch suspicious account activity before funds leave the network. Traditional static thresholds often miss fraud because normal spending varies wildly by customer. This project establishes dynamic per-account baselines and tracks transaction velocity to flag unusual spending spikes, unknown locations, and rapid-fire transfers for compliance review.

## Repository Structure
- `data/raw_transactions.sql` — Schema setup and sample banking transaction dataset.
- `sql/01_high_value_outliers.sql` — Uses `AVG() OVER (PARTITION BY account_id)` to flag transactions exceeding 3x an account's personal average or originating from an unknown location.
- `sql/02_rapid_velocity_window.sql` — Uses `LAG()` and timestamp intervals to detect rapid back-to-back transfers within 10 minutes.
- `sql/03_fraud_risk_view.sql` — Combines all risk rules into a unified `view_fraud_risk_monitor` reporting view.

## Key SQL Techniques Used
- **Window Functions:** `AVG() OVER (PARTITION BY ...)`, `LAG() OVER (PARTITION BY ... ORDER BY ...)`
- **Time-Series & Interval Logic:** `EXTRACT(EPOCH FROM ...)` to measure minutes between consecutive transactions
- **Structured Logic:** Common Table Expressions (`WITH`) and multi-condition `CASE WHEN` risk classification
- **Reporting Layer:** `CREATE VIEW`

## Fraud Detection Rules
- **High Risk: Unknown Location** — Transaction originates from an unrecognized or masked location.

- ## Key Fraud Findings
- **High-Risk Dollar Concentration:** Only **4 of 12 transactions (33.3%)** were flagged for review, yet they accounted for **$9,970.00 (87.8%)** of total transaction volume ($11,360.00).
- **Primary Exposure Drivers:** Single-event anomalies (Unusual Amount Spike at $4,800.00 and Unknown Location at $3,200.00) drove 80.2% of flagged dollar exposure, while Rapid Velocity caught structured back-to-back transfers ($1,970.00 across 6 minutes).

![Fraud Risk Pivot Table and Chart](fraud_dashboard.png)
- **High Risk: Unusual Amount Spike** — Transaction exceeds 3x the account's personal average spend.
- **High Risk: Rapid Velocity** — Consecutive transactions on the same account occur within 10 minutes of each other.
