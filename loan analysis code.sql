select*
from loan_applications;

select*
from borrower_profiles;


create table Loan_table as
select loan_id, a.borrower_id, application_date, loan_purpose, loan_amount, term_months, interest_rate, monthly_payment, dti_ratio, loan_status, days_delinquent, defaulted, age, state, education_level, employment_status, years_employed, annual_income, credit_score, home_ownership, dependents, existing_monthly_debt
from borrower_profiles as a
join loan_applications as b on a.borrower_id=b.borrower_id
;

select*
from loan_table;

select avg(defaulted)*100
from loan_table;

SELECT distinct
CASE
	WHEN credit_score between 520 and 599 THEN '520-599'
    when credit_score between 600 and 649 THEN '600-649'
    when credit_score between 650 and 699 THEN '650-699'
    WHEN credit_score BETWEEN 700 AND 749 THEN '700-749'
    ELSE '750+'
    END AS credit_score_range,
COUNT(*) AS total_loans,
sum(defaulted) as defaulted,
round(avg(defaulted)*100, 2) as defaulted_rate
FROM loan_table
group by credit_score_range
order by credit_score_range asc;   

#DTI ratio
SELECT
  CASE
    WHEN dti_ratio < 25 THEN '1-24.9'
    WHEN dti_ratio < 50 THEN '25-49.9'
    WHEN dti_ratio < 75 THEN '50-74.9'
    WHEN dti_ratio < 100 THEN '75-99.9'
    ELSE '100+'
  END AS dti_range,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS absolute_variance
FROM loan_table
GROUP BY dti_range
ORDER BY default_rate;

#Interest rate
SELECT
  CASE
    WHEN interest_rate < 7 THEN '5.00-6.99'
    WHEN interest_rate < 9 THEN '7.00-8.99'
    WHEN interest_rate < 11 THEN '9.00-10.99'
    WHEN interest_rate < 13 THEN '11.00-12.99'
    ELSE '13.00+'
  END AS interest_rate_range,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS absolute_variance
FROM loan_table
GROUP BY interest_rate_range
ORDER BY default_rate desc;

-- Annual income
SELECT
  CASE
    WHEN annual_income < 40000 THEN '<40k'
    WHEN annual_income < 80000 THEN '40k-79.9k'
    WHEN annual_income < 120000 THEN '80k-119.9k'
    ELSE '120k+'
  END AS income_group,
COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY income_group
ORDER BY default_rate desc;

-- Years employed (under 2 vs 2+)
SELECT
  CASE
    WHEN years_employed < 2 THEN '<2 years'
    ELSE '2+ years'
  END AS tenure_group,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS absolute_variance
FROM loan_table
GROUP BY tenure_group
ORDER BY default_rate desc;

-- Years employed  
SELECT
  CASE
    WHEN years_employed < 2 THEN '<2 years'
    WHEN years_employed < 5 THEN '2-4.9 years'
    WHEN years_employed < 10 THEN '5-9.9 years'
    ELSE '10+ years'
  END AS tenure_group,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY tenure_group
ORDER BY default_rate;

-- Employment status
SELECT
  employment_status,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY employment_status
ORDER BY default_rate DESC;

-- Loan purpose
SELECT
  loan_purpose,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY loan_purpose
ORDER BY default_rate DESC;

-- Loan amount
SELECT
  CASE
    WHEN loan_amount < 10000 THEN '<10000'
    WHEN loan_amount < 20000 THEN '10000-19999'
    WHEN loan_amount < 30000 THEN '20000-29999'
    WHEN loan_amount < 40000 THEN '30000-39999'
    ELSE '40000+'
  END AS loan_amount_range,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY loan_amount_range
ORDER BY default_rate;

-- Monthly repayment (2,000+ vs under 2,000)
SELECT
  CASE
    WHEN monthly_payment < 2000 THEN 'under 2000'
    ELSE '2000+'
  END AS payment_group,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY payment_group
ORDER BY default_rate;

-- Home ownership
SELECT
  home_ownership,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY home_ownership
ORDER BY default_rate DESC;

#CREDIT SCORE COMBINED WITH OTHER FACTORS

-- Credit score x DTI
SELECT
  CASE
    WHEN credit_score < 600 THEN '520-599'
    WHEN credit_score < 650 THEN '600-649'
    WHEN credit_score < 700 THEN '650-699'
    WHEN credit_score < 750 THEN '700-749'
    ELSE '750+'
  END AS credit_score_range,
  CASE
    WHEN dti_ratio < 25 THEN '1-24.9'
    WHEN dti_ratio < 50 THEN '25-49.9'
    WHEN dti_ratio < 75 THEN '50-74.9'
    WHEN dti_ratio < 100 THEN '75-99.9'
    ELSE '100+'
  END AS dti_range,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY credit_score_range, dti_range
ORDER BY default_rate;

-- Credit score x DTI (below 50 vs 50+)
SELECT
  CASE
    WHEN credit_score < 600 THEN '520-599'
    WHEN credit_score < 650 THEN '600-649'
    WHEN credit_score < 700 THEN '650-699'
    WHEN credit_score < 750 THEN '700-749'
    ELSE '750+'
  END AS credit_score_range,
  CASE
    WHEN dti_ratio < 50 THEN '<50'
    ELSE '50+'
  END AS dti_group,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY credit_score_range, dti_group
ORDER BY credit_score_range;

-- Credit score x income
SELECT
  CASE
    WHEN credit_score < 600 THEN '520-599'
    WHEN credit_score < 650 THEN '600-649'
    WHEN credit_score < 700 THEN '650-699'
    WHEN credit_score < 750 THEN '700-749'
    ELSE '750+'
  END AS credit_score_range,
  CASE
    WHEN annual_income < 40000 THEN '<40k'
    WHEN annual_income < 80000 THEN '40k-79.9k'
    WHEN annual_income < 120000 THEN '80k-119.9k'
    ELSE '120k+'
  END AS income_group,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY credit_score_range, income_group
ORDER BY credit_score_range;

-- Credit score x interest rate (five groups)
SELECT
  CASE
    WHEN credit_score < 600 THEN '520-599'
    WHEN credit_score < 650 THEN '600-649'
    WHEN credit_score < 700 THEN '650-699'
    WHEN credit_score < 750 THEN '700-749'
    ELSE '750+'
  END AS credit_score_range,
  CASE
    WHEN interest_rate < 7 THEN '5.00-6.99'
    WHEN interest_rate < 9 THEN '7.00-8.99'
    WHEN interest_rate < 11 THEN '9.00-10.99'
    WHEN interest_rate < 13 THEN '11.00-12.99'
    ELSE '13.00+'
  END AS interest_rate_range,
 COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY credit_score_range, interest_rate_range
ORDER BY credit_score_range;

-- Credit score x interest rate (under 10% vs 10%+)
SELECT
  CASE
    WHEN credit_score < 600 THEN '520-599'
    WHEN credit_score < 650 THEN '600-649'
    WHEN credit_score < 700 THEN '650-699'
    WHEN credit_score < 750 THEN '700-749'
    ELSE '750+'
  END AS credit_score_range,
  CASE
    WHEN interest_rate < 10 THEN '<10'
    ELSE '10+'
  END AS rate_group,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY credit_score_range, rate_group
ORDER BY credit_score_range;

#Credit score x loan amount
SELECT
  CASE
    WHEN credit_score < 600 THEN '520-599'
    WHEN credit_score < 650 THEN '600-649'
    WHEN credit_score < 700 THEN '650-699'
    WHEN credit_score < 750 THEN '700-749'
    ELSE '750+'
  END AS credit_score_range,
  CASE
    WHEN loan_amount < 10000 THEN '<10000'
    WHEN loan_amount < 20000 THEN '10000-19999'
    WHEN loan_amount < 30000 THEN '20000-29999'
    WHEN loan_amount < 40000 THEN '30000-39999'
    ELSE '40000+'
  END AS loan_amount_range,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
  FROM loan_table
GROUP BY credit_score_range, loan_amount_range
ORDER BY credit_score_range;

-- Credit score x monthly repayment (2,000+ vs under)
SELECT
  CASE
    WHEN credit_score < 600 THEN '520-599'
    WHEN credit_score < 650 THEN '600-649'
    WHEN credit_score < 700 THEN '650-699'
    WHEN credit_score < 750 THEN '700-749'
    ELSE '750+'
  END AS credit_score_range,
  CASE
    WHEN monthly_payment < 2000 THEN 'under 2000'
    ELSE '2000+'
  END AS payment_group,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY credit_score_range, payment_group
ORDER BY credit_score_range;

-- Credit score x home ownership
SELECT
  CASE
    WHEN credit_score < 600 THEN '520-599'
    WHEN credit_score < 650 THEN '600-649'
    WHEN credit_score < 700 THEN '650-699'
    WHEN credit_score < 750 THEN '700-749'
    ELSE '750+'
  END AS credit_score_range,
  home_ownership,
	COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY credit_score_range, home_ownership
ORDER BY credit_score_range;

-- Credit score x loan purpose (cells are small, so read with total_loan)
SELECT
  CASE
    WHEN credit_score < 600 THEN '520-599'
    WHEN credit_score < 650 THEN '600-649'
    WHEN credit_score < 700 THEN '650-699'
    WHEN credit_score < 750 THEN '700-749'
    ELSE '750+'
  END AS credit_score_range,
  loan_purpose,
  COUNT(*) AS total_loan,
  SUM(defaulted) AS total_defaults,
  ROUND(AVG(defaulted)*100, 2) AS default_rate,
  ROUND(AVG(defaulted)*100, 2) - 12 AS Absolute_variance
FROM loan_table
GROUP BY credit_score_range, loan_purpose
ORDER BY credit_score_range DESC;