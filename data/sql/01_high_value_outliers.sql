-- Flag transactions that spike >3x above an account's personal average or originate from an unknown location
WITH account_baselines AS (
    SELECT
        transaction_id,
        account_id,
        account_holder,
        transaction_time,
        merchant_category,
        location,
        amount,
        ROUND(AVG(amount) OVER (PARTITION BY account_id), 2) AS account_avg_spend
    FROM raw_transactions
)
SELECT
    transaction_id,
    account_id,
    account_holder,
    transaction_time,
    merchant_category,
    location,
    amount,
    account_avg_spend,
    ROUND(amount / account_avg_spend, 2) AS spend_multiplier,
    CASE
        WHEN location = 'Unknown' THEN 'High Risk: Unknown Location'
        WHEN amount > (account_avg_spend * 3) THEN 'High Risk: Unusual Amount Spike'
        ELSE 'Normal Activity'
    END AS outlier_flag
FROM account_baselines
ORDER BY spend_multiplier DESC;
