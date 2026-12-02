SELECT
    loan_purpose,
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
GROUP BY loan_purpose



SELECT
    DTI_band,
    loan_purpose,

    COUNT(*) AS total_loans,

    ROUND(
        100.0 * SUM(CASE
            WHEN loan_paid_back = 'Repaid'
            THEN 1
            ELSE 0
        END) / COUNT(*),
        2
    ) AS repayment_rate

FROM loans

GROUP BY
    DTI_band,
    loan_purpose
	order by
	DTI_band,
	repayment_rate DESC