# 📊 Customer Churn & Retention Analysis

### Turning Customer Data into Actionable Business Insights

<p align="center">

**An end-to-end data analytics portfolio project using SQL, Python, and Power BI.**

</p>

---

## 📌 Dashboard Preview

![Customer Churn Power BI Dashboard](Images/dashboard.PNG)

---

## 🚀 Project Overview

Customer churn is a major challenge for subscription-based businesses. Understanding why customers leave helps organizations improve customer satisfaction, strengthen retention strategies, and make better business decisions.

In this project, I analyzed **100,000 telecom customer records** to identify customer churn patterns, understand customer behavior, and explore factors associated with customer cancellations.

I used SQL for business analysis, Python for exploratory data analysis, and Power BI to build an interactive dashboard.

## 🎯 Business Objectives

- Measure overall customer churn and retention rates.
- Identify customer groups with higher churn rates.
- Analyze churn across different contract types.
- Compare churn rates across payment methods.
- Understand the relationship between monthly charges and customer churn.
- Identify opportunities to improve customer retention.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data querying, validation, and KPI calculations |
| Python | Data cleaning and exploratory data analysis |
| Pandas & NumPy | Data manipulation and analysis |
| Matplotlib & Seaborn | Data visualization |
| Power BI | Interactive dashboard development |

## 📂 Project Structure

```text
Customer-Churn-Retention-Analysis/
│
├── Images/
│   └── dashboard_overview.png
│
├── SQL/
│   ├── business_analysis.sql
│   └── data_quality_checks.sql
│
├── Python/
│   └── customer_churn_analysis.py
│
├── PowerBI/
│   └── Customer_Churn_Dashboard.pbix
│
└── README.md
```

## 📈 Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Customers | 100,000 |
| Churned Customers | 33,144 |
| Retained Customers | 66,856 |
| Overall Churn Rate | 33.14% |
| Retention Rate | 66.86% |

## 🔍 Key Business Insights

### 1. New Customers Have Higher Churn

Customers with 1–12 months of tenure have a churn rate of **64.01%**, considerably higher than customers in other tenure groups.

### 2. Higher Monthly Charges Among Churned Customers

- Churned customers: **$94.36 average monthly charges**
- Retained customers: **$72.85 average monthly charges**

This suggests that pricing and perceived value may deserve further investigation.

### 3. Payment Method Shows Similar Churn Rates

Churn rates across the four payment methods are relatively close, at approximately 33%.

Payment method alone does not appear to be a strong differentiator in this dataset.

### 4. Customer Retention Opportunity

The first 12 months represent an important period for customer retention. Early engagement and customer support initiatives may help address this risk.

## 💡 Business Recommendations

- Introduce onboarding and engagement programs for new customers.
- Monitor customers with higher monthly charges.
- Investigate customer satisfaction and perceived service value.
- Develop targeted retention campaigns for customers in their first year.
- Continue monitoring churn across contract and customer segments.

## 📊 Analysis Workflow

**1. SQL Analysis**
- Data validation and quality checks.
- Customer segmentation.
- Business KPI calculations.
- Churn and retention analysis.

**2. Python Analysis**
- Data inspection and cleaning.
- Exploratory data analysis.
- Statistical summaries.
- Customer behavior visualizations.

**3. Power BI Dashboard**
- Interactive KPI cards.
- Customer churn analysis by tenure.
- Contract and payment method comparisons.
- Monthly charges comparison.
- Key customer insights.

## 📌 Dataset Information

The dataset contains 100,000 customer records and the following fields:

- CustomerID
- Age
- Gender
- Tenure
- MonthlyCharges
- Contract
- PaymentMethod
- TotalCharges
- Churn

## ⚠️ Important Notes

- This project is for educational and portfolio purposes.
- The analysis describes patterns and associations, not proven causes of churn.
- The dataset is a customer snapshot, so the results should not be interpreted as monthly churn trends.
- The dataset is not included in this repository unless redistribution permission is confirmed.

## 👩‍💻 About This Project

This project demonstrates my ability to use SQL, Python, and Power BI to analyze business data, identify customer behavior patterns, and communicate insights through data visualization.

**Thanks for visiting my project!** ⭐

