USE finance_analytics;


-- Verifying the tables
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_transactions
FROM transactions;

-- Step 1: Verify the imported data
-- Question 1: How many records are present in each table?
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_transactions
FROM transactions;


-- Question 2: Check for duplicate transaction IDs
SELECT
    transaction_id,
    COUNT(*) AS duplicate_count
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;


-- Question 3: Check transaction status and fraud distribution
SELECT
	transaction_status,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY transaction_status
ORDER BY total_transactions DESC;

SELECT
	is_fraud,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY is_fraud;


-- Step 2: Overall business performance
-- Question 4: What are the overall transaction KPIs?
SELECT
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(amount), 2) AS total_transaction_amount,
    ROUND(AVG(amount), 2) AS average_transaction_amount,
    ROUND(AVG(risk_score), 2) AS average_risk_score
FROM transactions;


-- Question 5: Which transaction types have the highest transaction volume and value?
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount
FROM transactions
GROUP BY transaction_type
ORDER BY total_amount DESC;


-- Question 6: Which transaction channels are used most frequently?
SELECT
    channel,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM transactions), 2) AS transaction_percentage
FROM transactions
GROUP BY channel
ORDER BY total_transactions DESC;


-- Step 3: Transaction status and risk analysis
-- Question 7: What is the success rate for each transaction channel?
SELECT
    channel,
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN transaction_status = 'Success' THEN 1
        ELSE 0
    END) AS successful_transactions,
    ROUND(
        100.0 * SUM(CASE
            WHEN transaction_status = 'Success' THEN 1
            ELSE 0
        END) / COUNT(*),
        2
    ) AS success_rate_percentage
FROM transactions
GROUP BY channel
ORDER BY success_rate_percentage DESC;


-- Question 8: Which transaction types have the highest failure rates?
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN transaction_status = 'Failed' THEN 1
        ELSE 0
    END) AS failed_transactions,
    ROUND(
        100.0 * SUM(CASE
            WHEN transaction_status = 'Failed' THEN 1
            ELSE 0
        END) / COUNT(*),
        2
    ) AS failure_rate_percentage
FROM transactions
GROUP BY transaction_type
ORDER BY failure_rate_percentage DESC;


-- Question 9: What is the fraud rate for each transaction type?
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN is_fraud = 'Yes' THEN 1
        ELSE 0
    END) AS fraud_transactions,
    ROUND(
        100.0 * SUM(CASE
            WHEN is_fraud = 'Yes' THEN 1
            ELSE 0
        END) / COUNT(*),
        2
    ) AS fraud_rate_percentage
FROM transactions
GROUP BY transaction_type
ORDER BY fraud_rate_percentage DESC;


-- Question 10: Which channels have the highest average risk scores?
SELECT
    channel,
    COUNT(*) AS total_transactions,
    ROUND(AVG(risk_score), 2) AS average_risk_score,
    MAX(risk_score) AS highest_risk_score
FROM transactions
GROUP BY channel
ORDER BY average_risk_score DESC;


-- Step 4: Date-based analysis
-- Question 11: How does transaction activity change month by month?
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_transaction_amount,
    ROUND(AVG(amount), 2) AS average_transaction_amount
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;


-- Question 12: Which days of the week have the highest transaction activity?
SELECT
	DAYNAME(transaction_date) AS day_of_week,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY DAYOFWEEK(transaction_date), DAYNAME(transaction_date)
ORDER BY DAYOFWEEK(transaction_date);



-- Step 5: Customer analysis using JOIN
-- Question 13: Which customer segments generate the most transaction activity?
SELECT
    c.customer_segment,
    COUNT(t.transaction_id) AS total_transactions,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    ROUND(SUM(t.amount), 2) AS total_transaction_amount,
    ROUND(AVG(t.amount), 2) AS average_transaction_amount
FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
GROUP BY c.customer_segment
ORDER BY total_transaction_amount DESC;


-- Question 14: Which states have the highest transaction values?
SELECT
    c.state,
    COUNT(t.transaction_id) AS total_transactions,
    ROUND(SUM(t.amount), 2) AS total_transaction_amount,
    COUNT(DISTINCT c.customer_id) AS total_customers
FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
GROUP BY c.state
ORDER BY total_transaction_amount DESC;


-- Question 15: How does transaction activity differ by occupation?
SELECT
    c.occupation,
    COUNT(t.transaction_id) AS total_transactions,
    ROUND(SUM(t.amount), 2) AS total_transaction_amount,
    ROUND(AVG(t.amount), 2) AS average_transaction_amount
FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
GROUP BY c.occupation
ORDER BY total_transaction_amount DESC;


-- Step 6: Advanced SQL analysis
-- Question 16: Which transactions are larger than the average transaction amount?
SELECT
    transaction_id,
    customer_id,
    transaction_date,
    transaction_type,
    amount
FROM transactions
WHERE amount > (
    SELECT AVG(amount)
    FROM transactions
)
ORDER BY amount DESC;


-- Question 17: Rank customer segments by total transaction value
WITH segment_summary AS (
    SELECT
        c.customer_segment,
        COUNT(t.transaction_id) AS total_transactions,
        SUM(t.amount) AS total_amount
    FROM customers c
    JOIN transactions t
        ON c.customer_id = t.customer_id
    GROUP BY c.customer_segment
)
SELECT
    customer_segment,
    total_transactions,
    ROUND(total_amount, 2) AS total_amount,
    DENSE_RANK() OVER (
        ORDER BY total_amount DESC
    ) AS segment_rank
FROM segment_summary;


-- Question 18: Find the top five customers by transaction value
SELECT
    c.customer_id,
    CONCAT_WS(' ', c.fisrt_name, c.second_name) AS customer_name,
    c.customer_segment,
    COUNT(t.transaction_id) AS total_transactions,
    ROUND(SUM(t.amount), 2) AS total_transaction_amount
FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
GROUP BY
    c.customer_id,
    c.fisrt_name,
    c.second_name,
    c.customer_segment
ORDER BY total_transaction_amount DESC
LIMIT 5;


-- Question 19: Compare each month's transaction value with the previous month
WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
        SUM(amount) AS total_amount
    FROM transactions
    GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
),
monthly_comparison AS (
    SELECT
        transaction_month,
        total_amount,
        LAG(total_amount) OVER (
            ORDER BY transaction_month
        ) AS previous_month_amount
    FROM monthly_summary
)
SELECT
    transaction_month,
    ROUND(total_amount, 2) AS total_amount,
    ROUND(previous_month_amount, 2) AS previous_month_amount,
    ROUND(total_amount - previous_month_amount, 2) AS amount_change,
    ROUND(
        100.0 * (total_amount - previous_month_amount)
        / NULLIF(ABS(previous_month_amount), 0),
        2
    ) AS percentage_change
FROM monthly_comparison
ORDER BY transaction_month;


-- Question 20: Identify customers whose recorded transactions occurred before their join dates
SELECT
    c.customer_id,
    CONCAT_WS(' ', c.fisrt_name, c.second_name) AS customer_name,
    c.join_date,
    COUNT(t.transaction_id) AS transactions_before_join_date,
    MIN(t.transaction_date) AS first_early_transaction,
    MAX(t.transaction_date) AS last_early_transaction
FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
WHERE t.transaction_date < c.join_date
GROUP BY
    c.customer_id,
    c.fisrt_name,
    c.second_name,
    c.join_date
ORDER BY transactions_before_join_date DESC;


-- -----------------------------------------------------------------------------------------------------------

-- Q1. Count how many employees belong to the IT department and how many do not belong to IT. Display both counts in separate columns.
SELECT
	COUNT(CASE
		WHEN department = 'IT' THEN 1
	END) AS employees_in_IT,
    
    COUNT(CASE
		WHEN department <> 'IT' THEN 1
        END) AS employees_not_in_IT
FROM employees;
