-- Detect rapid-fire transactions occurring within 10 minutes of the previous transaction on the same account
WITH transaction_intervals AS (
    SELECT
        transaction_id,
        account_id,
        account_holder,
        transaction_time,
        merchant_category,
        amount,
        LAG(transaction_time) OVER (
            PARTITION BY account_id 
            ORDER BY transaction_time
        ) AS previous_txn_time
    FROM raw_transactions
)
SELECT
    transaction_id,
    account_id,
    account_holder,
    previous_txn_time,
    transaction_time,
    ROUND(EXTRACT(EPOCH FROM (transaction_time - previous_txn_time)) / 60, 1) AS minutes_since_last_txn,
    amount,
    CASE
        WHEN EXTRACT(EPOCH FROM (transaction_time - previous_txn_time)) / 60 <= 10 
        THEN 'High Risk: Rapid Velocity (<10 mins)'
        ELSE 'Normal Pacing'
    END AS velocity_flag
FROM transaction_intervals
ORDER BY account_id, transaction_time;
