/*
PROJECT TITLE: CUSTOMER CHURN ANALYSIS REPORT
AUTHOR: Aijaz Ahmed
TOOLS USED: MySQL Workbench 8.0

DESCRIPTION:
End-to-end SQL analytics project exploring customer churn patterns, financial impact,
and behavioral insights across demographics, service types, and contract structures.
The report is structured into five business sections, containing 15+ key analyses
and ready for integration with Python and Power BI.
*/

-- SECTION 01: COMPANY PERFORMANCE & CHURN OVERVIEW

-- Company Performance Overview

SELECT
    -- Total customer base
    FORMAT(COUNT(customerID), 0) AS 'Total Customers',

    -- Total number of churned customers
    FORMAT(SUM(ChurnFlag), 0) AS 'Churned Customers',

    -- Overall churn percentage
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)',

    -- Average customer lifecycle (months)
    ROUND(AVG(tenure), 1) AS 'Average Tenure (Months)',

    -- Average monthly charges per customer
    CONCAT('$', FORMAT(ROUND(AVG(MonthlyCharges), 2), 1)) AS 'Average Monthly Charges',

    -- Average lifetime value per customer
    CONCAT('$', FORMAT(ROUND(AVG(LifetimeValue), 2), 1)) AS 'Average Lifetime Value'

FROM customerchurn;

-- Customer Lifecycle (Tenure Group)

SELECT
    -- Classify customers into tenure-based lifecycle groups
    CASE
        WHEN tenure < 12 THEN '0–12 months'
        WHEN tenure BETWEEN 12 AND 24 THEN '1–2 years'
        WHEN tenure BETWEEN 24 AND 48 THEN '2–4 years'
        ELSE '4+ years'
    END AS 'Tenure Group',

    -- Total number of customers in each group
    FORMAT(COUNT(*), 0) AS 'Total Customers',

    -- Total churned customers in each group
    FORMAT(SUM(ChurnFlag), 0) AS 'Churned Customers',

    -- Churn rate per group, formatted as a percentage
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    CASE
        WHEN tenure < 12 THEN '0–12 months'
        WHEN tenure BETWEEN 12 AND 24 THEN '1–2 years'
        WHEN tenure BETWEEN 24 AND 48 THEN '2–4 years'
        ELSE '4+ years'
    END

-- Order results by highest churn rate

ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- Revenue vs Retention
SELECT
    -- Customer churn status (Yes = churned, No = retained)
    Churn AS 'Customer Status',

    -- Average lifetime value per customer (total expected revenue)
    CONCAT('$', FORMAT(ROUND(AVG(LifetimeValue), 2), 1)) AS 'Average Lifetime Value',

    -- Average monthly billing per customer
    CONCAT('$', FORMAT(ROUND(AVG(MonthlyCharges), 2), 1)) AS 'Average Monthly Charges'

FROM customerchurn
GROUP BY Churn
ORDER BY AVG(LifetimeValue) DESC;

-- SECTION 02: CUSTOMER PROFILE ANALYSIS

-- Demographic Breakdown

SELECT
    -- Customer gender
    gender AS 'Gender',

    -- Indicates if the customer is a senior citizen (1 = Yes, 0 = No)
    SeniorCitizen AS 'Senior Citizen',

    -- Relationship status
    Partner AS 'Has Partner',

    -- Family responsibility indicator
    Dependents AS 'Has Dependents',

    -- Churn percentage within each demographic group
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    gender,
    SeniorCitizen,
    Partner,
    Dependents
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- Household Loyalty Index

SELECT
    -- Indicates if the customer has a partner (Yes/No)
    Partner AS 'Has Partner',

    -- Indicates if the customer has dependents (Yes/No)
    Dependents AS 'Has Dependents',

    -- Total number of customers in each group
    FORMAT(COUNT(*), 0) AS 'Total Customers',

    -- Percentage of customers who churned within each household type
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    Partner,
    Dependents
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- SECTION 03: SERVICE & SUBSCRIPTION BEHAVIOR

-- Contract Retention Analysis

SELECT
    -- Type of customer contract
    Contract AS 'Contract Type',

    -- Total number of customers under each contract type
    FORMAT(COUNT(*), 0) AS 'Total Customers',

    -- Number of churned customers in each contract type
    FORMAT(SUM(ChurnFlag), 0) AS 'Churned Customers',

    -- Churn rate as a percentage
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    Contract
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- Service Type Impact

SELECT
    -- Type of internet service subscribed by the customer
    InternetService AS 'Internet Service Type',

    -- Churn rate (%) for each service type
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)',

    -- Average monthly billing for the service type
    CONCAT('$', FORMAT(ROUND(AVG(MonthlyCharges), 2), 1)) AS 'Average Monthly Charges'

FROM customerchurn
GROUP BY
    InternetService
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- Support Influence (OnlineSecurity + TechSupport)

SELECT
    -- Online security subscription status (Yes/No)
    OnlineSecurity AS 'Online Security Service',

    -- Technical support availability (Yes/No)
    TechSupport AS 'Tech Support Service',

    -- Churn rate (%) for each service combination
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    OnlineSecurity,
    TechSupport
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- Service Bundle Effect

SELECT
    -- Indicates if customer has Streaming TV service (Yes/No)
    StreamingTV AS 'Has Streaming TV',

    -- Indicates if customer has Streaming Movies service (Yes/No)
    StreamingMovies AS 'Has Streaming Movies',

    -- Total number of customers with this bundle combination
    FORMAT(COUNT(*), 0) AS 'Total Customers',

    -- Churn rate (%) for each service bundle combination
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    StreamingTV,
    StreamingMovies
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- SECTION 04: FINANCIAL BEHAVIOR

-- Pricing Sensitivity

SELECT
    -- Categorize customers into spending tiers based on monthly charges
    CASE
        WHEN MonthlyCharges < 40 THEN 'Low (<$40)'
        WHEN MonthlyCharges BETWEEN 40 AND 80 THEN 'Medium ($40–$80)'
        ELSE 'High (>$80)'
    END AS 'Charge Range',

    -- Total number of customers in each pricing group
    FORMAT(COUNT(*), 0) AS 'Total Customers',

    -- Churn rate (%) for each group
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    CASE
        WHEN MonthlyCharges < 40 THEN 'Low (<$40)'
        WHEN MonthlyCharges BETWEEN 40 AND 80 THEN 'Medium ($40–$80)'
        ELSE 'High (>$80)'
    END

ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;

-- Payment Convenience Impact

SELECT
    -- Customer's payment method type
    PaymentMethod AS 'Payment Method',

    -- Total number of customers using each payment method
    FORMAT(COUNT(*), 0) AS 'Total Customers',

    -- Total churned customers per payment method
    FORMAT(SUM(ChurnFlag), 0) AS 'Churned Customers',

    -- Churn rate (%) for each payment method
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    PaymentMethod
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- Billing Behavior

SELECT
    -- Billing preference (Yes = Paperless, No = Traditional)
    PaperlessBilling AS 'Paperless Billing',

    -- Churn rate (%) for each billing type
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    PaperlessBilling
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- SECTION 05: CROSS-DIMENSION INSIGHTS

-- Contract × Internet Service

SELECT
    -- Type of customer contract
    Contract AS 'Contract Type',

    -- Type of internet service subscribed
    InternetService AS 'Internet Service Type',

    -- Total customers in each contract–service combination
    FORMAT(COUNT(*), 0) AS 'Total Customers',

    -- Churn rate (%) for each combination
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    Contract,
    InternetService
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- Payment Method × Contract

SELECT
    -- Customer's chosen payment method
    PaymentMethod AS 'Payment Method',

    -- Type of customer contract
    Contract AS 'Contract Type',

    -- Total customers under this payment-contract combination
    FORMAT(COUNT(*), 0) AS 'Total Customers',

    -- Churn rate (%) for each group
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    PaymentMethod,
    Contract
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
-- SeniorCitizen × Internet Service

SELECT
    -- Indicates if the customer is a senior citizen (1 = Yes, 0 = No)
    SeniorCitizen AS 'Senior Citizen',

    -- Type of internet service subscribed
    InternetService AS 'Internet Service Type',

    -- Total number of customers in each group
    FORMAT(COUNT(*), 0) AS 'Total Customers',

    -- Churn rate (%) for each age–service combination
    CONCAT(ROUND(SUM(ChurnFlag) * 100.0 / COUNT(*), 1), '%') AS 'Churn Rate (%)'

FROM customerchurn
GROUP BY
    SeniorCitizen,
    InternetService
ORDER BY
    SUM(ChurnFlag) * 100.0 / COUNT(*) DESC;
    
/*
END OF REPORT
---------------------------------------------------------------------------------------------
SUMMARY:
- 15 Analytical Queries Across 5 Business Sections
- Covers KPIs, Lifecycle, Demographics, Services, Financials & Cross-Dimensions
- Fully Cleaned Dataset Exported: 'cleaned_churn_data.csv'
- Ready for Next Phase: Python Modeling & Power BI Dashboard Integration
*/