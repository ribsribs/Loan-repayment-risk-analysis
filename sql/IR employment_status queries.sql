SELECT
    IR_band,
    COUNT(*) AS total_loans,
    SUM(CASE
            WHEN loan_paid_back = 'Repaid'
            THEN 1
            ELSE 0
        END) AS repaid_loans,
   ROUND(
    100.0 * SUM(CASE
        WHEN loan_paid_back = 'Repaid'
        THEN 1
        ELSE 0
    END) / COUNT(*),
    2
) AS repayment_rate
FROM loans
GROUP BY IR_band



SELECT
    Credit_band,
    COUNT(*) AS total_loans,
    SUM(CASE
            WHEN loan_paid_back = 'Repaid'
            THEN 1
            ELSE 0
        END) AS repaid_loans,
   ROUND(
    100.0 * SUM(CASE
        WHEN loan_paid_back = 'Repaid'
        THEN 1
        ELSE 0
    END) / COUNT(*),
    2
) AS repayment_rate
FROM loans
GROUP BY Credit_band




