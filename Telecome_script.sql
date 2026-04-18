-- ==============================
-- TELECOM CHURN PROJECT (EXISTING DATA)
-- ==============================

-- 1. Use Database
USE telecom_analysis;

-- ==============================
-- 2. VERIFY TABLES
-- ==============================

SHOW TABLES;

-- ==============================
-- 3. CHECK SAMPLE DATA
-- ==============================

SELECT * FROM customers LIMIT 5;
SELECT * FROM billing LIMIT 5;
SELECT * FROM services LIMIT 5;
SELECT * FROM churn_status LIMIT 5;

-- ==============================
-- 4. JOIN MASTER DATASET
-- ==============================

SELECT 
    c.customer_id,
    c.tenure,
    b.MonthlyCharges,
    b.Contract,
    ch.Churn
FROM customers c
JOIN billing b ON c.customer_id = b.customer_id
JOIN churn_status ch ON c.customer_id = ch.customer_id;

-- ==============================
-- 5. CHURN RATE ANALYSIS
-- ==============================

SELECT 
    Churn,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM churn_status), 2) AS percentage
FROM churn_status
GROUP BY Churn;

-- ==============================
-- 6. CONTRACT VS CHURN
-- ==============================

SELECT 
    b.Contract,
    ch.Churn,
    COUNT(*) AS total_customers
FROM billing b
JOIN churn_status ch 
ON b.customer_id = ch.customer_id
GROUP BY b.Contract, ch.Churn;

-- ==============================
-- 7. REVENUE ANALYSIS
-- ==============================

SELECT 
    ch.Churn,
    ROUND(AVG(b.MonthlyCharges),2) AS avg_revenue
FROM billing b
JOIN churn_status ch 
ON b.customer_id = ch.customer_id
GROUP BY ch.Churn;

-- ==============================
-- 8. CUSTOMER BEHAVIOR ANALYSIS (MAIN QUERY)
-- ==============================

SELECT 
    ch.Churn,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM churn_status), 2) AS percentage,
    ROUND(AVG(c.tenure),2) AS avg_tenure,
    ROUND(AVG(b.MonthlyCharges),2) AS avg_charges
FROM customers c
JOIN billing b 
ON c.customer_id = b.customer_id
JOIN churn_status ch 
ON c.customer_id = ch.customer_id
GROUP BY ch.Churn;

-- ==============================
-- 9. HIGH RISK CUSTOMERS
-- ==============================

SELECT 
    c.customer_id,
    c.tenure,
    b.MonthlyCharges
FROM customers c
JOIN billing b 
ON c.customer_id = b.customer_id
JOIN churn_status ch 
ON c.customer_id = ch.customer_id
WHERE c.tenure <= 12
AND b.MonthlyCharges >= 50
AND ch.Churn = 'Yes';

-- ==============================
-- END OF PROJECT
-- ==============================