---

## Customer Segmentation & Retention Analytics (SQL + Python + Power BI)

---

### **Project Overview**

This end-to-end analytics project focuses on understanding, predicting, and visualizing **customer churn and retention** for a telecom business.

The goal was to help the company **identify high-risk customers**, **discover churn drivers**, and **design data-driven retention strategies** using SQL, Python, and Power BI.

---

## **Tech Stack**

| **Tool** | **Purpose** |
| --- | --- |
| 🧠 **Python (Pandas, Scikit-learn, Matplotlib, Seaborn)** | Predictive modeling & clustering |
| 🗃️ **SQL (MySQL / PostgreSQL)** | Data cleaning, transformation & KPI computation |
| 📈 **Power BI** | Business dashboards & storytelling |
| 🧮 **DAX** | Custom measures & calculated columns |

---

## **Project Structure**

```
Customer Segmentation & Retention Analytics (SQL + Python + Power BI)
│
├── SQL
│   ├── Customer Segmentation & Retention Analytics - SQL Queries.sql
│   └── Customer Segmentation & Retention Analytics - SQL Report.pdf
│
├── Python
│   ├── Customer Segmentation & Retention Analytics - Python Notebook.ipynb
│   └── Customer Segmentation & Retention Analytics - Python Report.pdf
│
└── Power BI
    ├── Customer_Churn_Financial_Performance_Dashboard.pbix
    ├── Customer Churn & Financial Performance Power BI Dashboard.pdf
    └── Customer Churn & Financial Performance Dashboard - Power BI Report.pdf
```

---

## **Phase 1 — SQL Analytics**

### **Goal:**

Clean the raw telecom dataset and uncover churn and retention patterns using SQL queries.

### **Key Analyses:**

- Customer churn rate by **tenure**, **contract type**, and **internet service**
- Impact of **payment methods**, **security services**, and **dependents**
- Segmentation of customers into **retention risk tiers**
- Created 20+ KPIs including:
    - Total Revenue
    - Average Discount
    - Top/Bottom 5 Products by Profit
    - Discount vs Profit Analysis
    - Customer Behavior Metrics

### **Key Insights:**

- **Month-to-month contracts** → 42.7% churn rate (highest risk)
- **Two-year contracts** → only 2.9% churn rate (most stable)
- **Fiber optic customers** → pay the most but churn fastest
- **Electronic check users** → 45.3% churn (payment friction indicator)

*All insights compiled in SQL Report.pdf*

---

## **Phase 2 - Python Machine Learning & Segmentation**

### **Goal:**

Build a predictive churn model and segment customers based on behavioral and financial patterns.

### **Key Steps:**

1. **Data Preprocessing**
    - Encoded categorical variables
    - Scaled numerical features
    - Split data (80% train / 20% test)
2. **Model Training**
    - Logistic Regression (Baseline)
    - Random Forest (Final Model)
3. **Evaluation Metrics**
    - Accuracy: **80.4% (LogReg)** | **78.5% (RF)**
    - Precision: **0.65**
    - Recall: **0.57**
    - AUC: **0.83**
4. **Clustering (K-Means, K=4)**
    
    Segmented customers into 4 personas based on tenure, charges, and value.
    

### **Customer Personas**

| **Cluster** | **Description** | **Churn Rate** | **Tenure** | **Spend** |
| --- | --- | --- | --- | --- |
| 0 | New Low-Spenders | 25% | Low | Low |
| 1 | Loyal High-Value Customers | 15% | High | High |
| 2 | Stable Mid-Tier Users | 5% | Mid | Medium |
| 3 | New High-Spenders (At Risk) | 48% | Low | High |

### **Key Insights:**

- **Short-tenure + high-spending** customers are most likely to churn.
- **Auto-pay customers** show strong retention.
- **Online security & tech support** services correlate with lower churn.

*All analysis are compiled in Python Report.pdf*

---

## **Phase 3 — Power BI Dashboard**

### **Goal:**

Deliver a visually appealing, interactive dashboard to summarize churn, revenue, and retention metrics for executives.

### **Page 1: Customer Churn & Financial Overview**

- KPIs: Total Customers, Churned Customers, Churn Rate, Avg Tenure, Avg Monthly Charges, Avg Customer Value
- Donut Chart: Churn vs Retention
- Line Chart: Churn Trend by Tenure Group
- Bar Charts:
    - Total Revenue by Contract Type
    - Avg Lifetime Value by Contract
    - Avg Monthly Charges by Internet Service

---

## **Business Impact**

Identified **top churn drivers** (contract type, tenure, monthly charges)

Built **predictive model** with 0.83 AUC to score churn risk

Designed **4 customer personas** for targeted retention strategies

Created **executive-level Power BI dashboard** integrating all KPIs

---

## **Key Learnings**

- SQL for **exploratory segmentation and KPI computation**
- Python for **predictive churn modeling and clustering**
- Power BI for **business storytelling and decision support**
- Full-stack analytics workflow from **data to insight to visualization**

---

## **Conclusion**

This project demonstrates a complete analytics lifecycle:

> Data → Insight → Prediction → Action
> 

It empowers a telecom business to:

- Predict churn before it happens
- Identify valuable but at-risk customers
- Improve retention and revenue stability through data-driven action

---

## **Prepared by**

**Aijaz Ahmed**

Data & BI Analyst

SQL | Python | Power BI
