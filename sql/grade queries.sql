SELECT
    Grade,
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
GROUP BY Grade

ALTER TABLE loans
RENAME COLUMN "First Characters" to "Grade"



SELECT
    DTI_band,
	Grade,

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
	Grade
	order by
	DTI_band,
	repayment_rate DESC
	
	
	
	SELECT
    Credit_band,
	Grade,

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
    Credit_band,
	Grade
	HAVING COUNT(*) >= 100
	order by
	Credit_band,
	repayment_rate DESC
	
	
	
	SELECT
    loan_purpose,
	Grade,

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
    loan_purpose,
	Grade
	HAVING COUNT(*) >= 100
	order by
	loan_purpose,
	repayment_rate DESC