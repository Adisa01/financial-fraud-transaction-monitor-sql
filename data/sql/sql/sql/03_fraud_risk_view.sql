-- Unified Fraud Risk View combining amount anomalies, unknown locations, and rapid velocity
CREATE VIEW view_fraud_risk_monitor AS
WITH enriched_transactions AS (
    SELECT
        transaction_id,
        account_id,
        account_holder,
        transaction_time,
        merchant_category,
        location,
        amount,
        ROUND(AVG(amount) OVER (PARTITION BY account_id), 2) AS account_avg_spend,
        LAG(transaction_time) OVER (
            PARTITION BY account_id
            ORDER BY transaction_time
        ) AS previous_txn_time
    FROM raw_transactions
),
scored_transactions AS (
    SELECT
        transaction_id,
        account_id,
        account_holder,
        transaction_time,
        merchant_category,
        location,
        amount,
        account_avg_spend,
        ROUND(EXTRACT(EPOCH FROM (transaction_time - previous_txn_time)) / 60, 1) AS minutes_since_last_txn,
        CASE
            WHEN location = 'Unknown' THEN 'High Risk: Unknown Location'
            WHEN amount > (account_avg_spend * 3) THEN 'High Risk: Unusual Amount Spike'
            WHEN EXTRACT(EPOCH FROM (transaction_time - previous_txn_time)) / 60 <= 10 THEN 'High Risk: Rapid Velocity'
            ELSE 'Low Risk: Normal'
        END AS risk_classification
    FROM enriched_transactions
)
SELECT
    *,
    CASE
        WHEN risk_classification LIKE 'High Risk%' THEN 'Flagged for Review'
        ELSE 'Cleared'
    END AS review_status
FROM scored_transactions;
