select count(*)
from loans

SELECT
    DTI_band,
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
GROUP BY DTI_band

SELECT
    employment_status,
    DTI_band,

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
    employment_status,
    DTI_band
	order by
	employment_status,
	repayment_rate DESC;
	
	
	
	SELECT
    IR_band,
    DTI_band,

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
    IR_band,
    DTI_band
	order by
	IR_band,
	repayment_rate DESC
	
	
	
	SELECT
    IR_band,
    Credit_band,
    DTI_band,

    COUNT(*) AS total_loans,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN loan_paid_back = 'Repaid'
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS repayment_rate

FROM loans

GROUP BY
    IR_band,
    Credit_band,
    DTI_band

ORDER BY
    IR_band,
    Credit_band,
    DTI_band