-- ============================================================
-- CUSTOMER CHURN & RETENTION ANALYTICS


CREATE DATABASE IF NOT EXISTS customer_churn_db;
USE customer_churn_db;

-- Run after importing cleaned_dataset.csv into customer_churn.
-- Validate:
SELECT COUNT(*) AS total_records FROM customer_churn;
SELECT * FROM customer_churn LIMIT 10;
DESCRIBE customer_churn;

-- ============================================================
-- SECTION 1: BUSINESS KPIs (1-6)
-- ============================================================

-- Q01. Overall customer, churned, retained and churn-rate KPIs
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) / COUNT(*), 2) AS retention_rate_pct
FROM customer_churn;

-- Q02. Average tenure, monthly charges and total charges by churn status
SELECT
    Churn,
    COUNT(*) AS customers,
    ROUND(AVG(tenure), 1) AS avg_tenure_months,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
    ROUND(AVG(TotalCharges), 2) AS avg_total_charges
FROM customer_churn
GROUP BY Churn;

-- Q03. Customer distribution by churn status
SELECT Churn, COUNT(*) AS customers,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM customer_churn), 2) AS customer_share_pct
FROM customer_churn
GROUP BY Churn;

-- Q04. Total monthly charges and total historical charges by churn status
SELECT
    Churn,
    COUNT(*) AS customers,
    ROUND(SUM(MonthlyCharges), 2) AS summed_monthly_charges,
    ROUND(SUM(TotalCharges), 2) AS summed_total_charges
FROM customer_churn
GROUP BY Churn;

-- Q05. Overall average monthly and total charges
SELECT
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
    ROUND(AVG(TotalCharges), 2) AS avg_total_charges,
    ROUND(MIN(MonthlyCharges), 2) AS min_monthly_charges,
    ROUND(MAX(MonthlyCharges), 2) AS max_monthly_charges
FROM customer_churn;

-- Q06. Churn rate by paperless billing
SELECT
    PaperlessBilling,
    COUNT(*) AS customers,
    SUM(Churn = 'Yes') AS churned_customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY PaperlessBilling
ORDER BY churn_rate_pct DESC;

-- ============================================================
-- SECTION 2: CUSTOMER DEMOGRAPHICS (7-11)
-- ============================================================

-- Q07. Churn rate by gender
SELECT gender, COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY gender
ORDER BY churn_rate_pct DESC;

-- Q08. Churn rate by senior-citizen status
SELECT
    CASE WHEN SeniorCitizen = 1 THEN 'Senior Citizen' ELSE 'Non-Senior Citizen' END AS customer_group,
    COUNT(*) AS customers,
    SUM(Churn = 'Yes') AS churned_customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY SeniorCitizen
ORDER BY churn_rate_pct DESC;

-- Q09. Churn by partner status
SELECT Partner, COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY Partner;

-- Q10. Churn by dependents status
SELECT Dependents, COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY Dependents;

-- Q11. Cross-segment churn by partner and dependents
SELECT Partner, Dependents,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY Partner, Dependents
HAVING COUNT(*) >= 30
ORDER BY churn_rate_pct DESC;

-- ============================================================
-- SECTION 3: CONTRACT & SERVICE ANALYSIS (12-18)
-- ============================================================

-- Q12. Churn rate by contract type
SELECT Contract, COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- Q13. Churn by internet service
SELECT InternetService, COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- Q14. Churn by payment method
SELECT PaymentMethod, COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- Q15. Churn by technical support availability
SELECT TechSupport, COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY TechSupport
ORDER BY churn_rate_pct DESC;

-- Q16. Churn by online security availability
SELECT OnlineSecurity, COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY OnlineSecurity
ORDER BY churn_rate_pct DESC;

-- Q17. Churn by phone service and multiple-line status
SELECT PhoneService, MultipleLines,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY PhoneService, MultipleLines
ORDER BY churn_rate_pct DESC;

-- Q18. Compare churn across selected service adoption combinations
SELECT
    InternetService, OnlineSecurity, TechSupport,
    COUNT(*) AS customers,
    SUM(Churn = 'Yes') AS churned_customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY InternetService, OnlineSecurity, TechSupport
HAVING COUNT(*) >= 30
ORDER BY churn_rate_pct DESC;

-- ============================================================
-- SECTION 4: FINANCIAL & REVENUE ANALYSIS (19-24)
-- ============================================================

-- Q19. Monthly charges and historical charges by contract
SELECT Contract, COUNT(*) AS customers,
       ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge,
       ROUND(SUM(MonthlyCharges), 2) AS summed_monthly_charges,
       ROUND(AVG(TotalCharges), 2) AS avg_total_charges,
       ROUND(SUM(TotalCharges), 2) AS summed_total_charges
FROM customer_churn
GROUP BY Contract
ORDER BY summed_monthly_charges DESC;

-- Q20. Monthly charges by churn status and contract
SELECT Contract, Churn, COUNT(*) AS customers,
       ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge,
       ROUND(SUM(MonthlyCharges), 2) AS summed_monthly_charges
FROM customer_churn
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

-- Q21. Monthly recurring charges associated with churned customers
-- This is a revenue-at-risk proxy, not confirmed lost revenue.
SELECT
    COUNT(*) AS churned_customers,
    ROUND(SUM(MonthlyCharges), 2) AS monthly_charges_at_risk,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge_of_churned
FROM customer_churn
WHERE Churn = 'Yes';

-- Q22. Customer count and churn rate by monthly charge band
SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Below 35'
        WHEN MonthlyCharges < 70 THEN '35 to below 70'
        WHEN MonthlyCharges < 100 THEN '70 to below 100'
        ELSE '100 and above'
    END AS monthly_charge_band,
    COUNT(*) AS customers,
    SUM(Churn = 'Yes') AS churned_customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY monthly_charge_band
ORDER BY MIN(MonthlyCharges);

-- Q23. Highest-value churned customers by historical total charges
SELECT customerID, tenure, Contract, MonthlyCharges, TotalCharges
FROM customer_churn
WHERE Churn = 'Yes'
ORDER BY TotalCharges DESC
LIMIT 20;

-- Q24. Average revenue measures by tenure group
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END AS tenure_group,
    COUNT(*) AS customers,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
    ROUND(AVG(TotalCharges), 2) AS avg_total_charges,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY tenure_group
ORDER BY MIN(tenure);

-- ============================================================
-- SECTION 5: CUSTOMER SUPPORT ANALYSIS (25-28)
-- ============================================================

-- Q25. Average admin and technical tickets by churn status
SELECT Churn,
       ROUND(AVG(numAdminTickets), 2) AS avg_admin_tickets,
       ROUND(AVG(numTechTickets), 2) AS avg_technical_tickets,
       ROUND(AVG(numAdminTickets + numTechTickets), 2) AS avg_total_tickets
FROM customer_churn
GROUP BY Churn;

-- Q26. Churn rate by total support ticket band
SELECT
    CASE
        WHEN numAdminTickets + numTechTickets = 0 THEN '0 tickets'
        WHEN numAdminTickets + numTechTickets <= 2 THEN '1-2 tickets'
        WHEN numAdminTickets + numTechTickets <= 5 THEN '3-5 tickets'
        ELSE '6+ tickets'
    END AS ticket_band,
    COUNT(*) AS customers,
    SUM(Churn = 'Yes') AS churned_customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY ticket_band
ORDER BY MIN(numAdminTickets + numTechTickets);

-- Q27. Customers with the highest combined support-ticket counts
SELECT customerID, Churn, tenure, Contract,
       numAdminTickets, numTechTickets,
       (numAdminTickets + numTechTickets) AS total_tickets
FROM customer_churn
ORDER BY total_tickets DESC, numTechTickets DESC
LIMIT 25;

-- Q28. Compare technical-ticket bands and churn
SELECT
    CASE
        WHEN numTechTickets = 0 THEN '0 technical tickets'
        WHEN numTechTickets = 1 THEN '1 technical ticket'
        WHEN numTechTickets BETWEEN 2 AND 3 THEN '2-3 technical tickets'
        ELSE '4+ technical tickets'
    END AS technical_ticket_band,
    COUNT(*) AS customers,
    SUM(Churn = 'Yes') AS churned_customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY technical_ticket_band
ORDER BY MIN(numTechTickets);

-- ============================================================
-- SECTION 6: ADVANCED ANALYTICS & SEGMENTATION (29-34)
-- ============================================================

-- Q29. Tenure group churn analysis
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END AS tenure_group,
    COUNT(*) AS customers,
    SUM(Churn = 'Yes') AS churned_customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY tenure_group
ORDER BY MIN(tenure);

-- Q30. Rank contract types by churn rate (MySQL 8 window function)
WITH contract_metrics AS (
    SELECT Contract,
           COUNT(*) AS customers,
           SUM(Churn = 'Yes') AS churned_customers,
           100.0 * SUM(Churn = 'Yes') / COUNT(*) AS churn_rate_pct
    FROM customer_churn
    GROUP BY Contract
)
SELECT Contract, customers, churned_customers,
       ROUND(churn_rate_pct, 2) AS churn_rate_pct,
       DENSE_RANK() OVER (ORDER BY churn_rate_pct DESC) AS churn_rank
FROM contract_metrics;

-- Q31. High monthly charge + short-tenure customers for proactive review
SELECT customerID, tenure, Contract, MonthlyCharges, TotalCharges, Churn
FROM customer_churn
WHERE tenure <= 12
  AND MonthlyCharges >= (SELECT AVG(MonthlyCharges) FROM customer_churn)
ORDER BY MonthlyCharges DESC, tenure ASC;

-- Q32. High support-ticket and high-charge customer segment
SELECT customerID, tenure, Contract, MonthlyCharges,
       numAdminTickets, numTechTickets,
       (numAdminTickets + numTechTickets) AS total_tickets,
       Churn
FROM customer_churn
WHERE (numAdminTickets + numTechTickets) >= 3
  AND MonthlyCharges >= (SELECT AVG(MonthlyCharges) FROM customer_churn)
ORDER BY Churn DESC, total_tickets DESC, MonthlyCharges DESC;

-- Q33. Customer-level revenue and support summary using a CTE
WITH customer_summary AS (
    SELECT customerID, Contract, tenure, MonthlyCharges, TotalCharges,
           numAdminTickets + numTechTickets AS total_tickets,
           Churn
    FROM customer_churn
)
SELECT
    CASE
        WHEN total_tickets >= 3 THEN 'High ticket activity'
        WHEN total_tickets >= 1 THEN 'Some ticket activity'
        ELSE 'No tickets'
    END AS support_segment,
    Churn,
    COUNT(*) AS customers,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
    ROUND(AVG(tenure), 1) AS avg_tenure
FROM customer_summary
GROUP BY support_segment, Churn
ORDER BY support_segment, Churn;

-- Q34. Top 10 combinations of contract and payment method by churn rate
SELECT Contract, PaymentMethod,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned_customers,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY Contract, PaymentMethod
HAVING COUNT(*) >= 30
ORDER BY churn_rate_pct DESC
LIMIT 10;

-- ============================================================
-- SECTION 7: BUSINESS PRIORITIZATION & RECOMMENDATIONS (35-38)
-- ============================================================

-- Q35. Segment-level churn and monthly charges at risk
SELECT
    Contract,
    InternetService,
    COUNT(*) AS churned_customers,
    ROUND(SUM(MonthlyCharges), 2) AS monthly_charges_at_risk,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge,
    ROUND(AVG(tenure), 1) AS avg_tenure
FROM customer_churn
WHERE Churn = 'Yes'
GROUP BY Contract, InternetService
HAVING COUNT(*) >= 10
ORDER BY monthly_charges_at_risk DESC;

-- Q36. Identify churned customers with high historical charges
-- Threshold uses the 75th percentile approximation via ordered rank.
WITH ranked AS (
    SELECT customerID, TotalCharges, MonthlyCharges, tenure, Contract, Churn,
           CUME_DIST() OVER (ORDER BY TotalCharges) AS charge_percentile
    FROM customer_churn
    WHERE TotalCharges IS NOT NULL
)
SELECT customerID, TotalCharges, MonthlyCharges, tenure, Contract
FROM ranked
WHERE Churn = 'Yes' AND charge_percentile >= 0.75
ORDER BY TotalCharges DESC;

-- Q37. Retention opportunity segments: churn rate and customer volume
SELECT
    Contract,
    tenure <= 12 AS first_year_customer,
    TechSupport,
    COUNT(*) AS customers,
    SUM(Churn = 'Yes') AS churned_customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY Contract, tenure <= 12, TechSupport
HAVING COUNT(*) >= 20
ORDER BY churn_rate_pct DESC, customers DESC;

-- Q38. Create a reusable view for Power BI / recurring churn KPI reporting
CREATE OR REPLACE VIEW vw_churn_business_summary AS
SELECT
    Contract,
    InternetService,
    PaymentMethod,
    Churn,
    COUNT(*) AS customer_count,
    ROUND(AVG(tenure), 2) AS avg_tenure,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
    ROUND(SUM(MonthlyCharges), 2) AS summed_monthly_charges,
    ROUND(SUM(TotalCharges), 2) AS summed_total_charges,
    ROUND(AVG(numAdminTickets + numTechTickets), 2) AS avg_support_tickets
FROM customer_churn
GROUP BY Contract, InternetService, PaymentMethod, Churn;

-- View validation:
SELECT * FROM vw_churn_business_summary;
