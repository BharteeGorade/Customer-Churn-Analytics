# 📊 Customer Churn Analytics Dashboard

An interactive **Power BI dashboard** that analyzes customer churn for a telecom company using the Telco Customer Churn dataset. The project covers data storage/exploration in SQL and visualization in Power BI to help identify *why* customers leave and *who* is most at risk.

![Customer Churn Analytics Dashboard](Dashboard/dashboard.png)

## 📌 Overview

Customer churn directly impacts revenue and growth. This dashboard breaks down churn patterns across contract types, payment methods, internet services, demographics, and tenure — enabling data-driven retention strategies.

## 🔑 Key Metrics (KPIs)

| Metric | Value |
|---|---|
| Total Customers | 7,032 |
| Churned Customers | 1,869 |
| Churn Rate | 26.58% |
| Total Revenue | 16.06M |
| Average Tenure | 32.42 months |

## 📈 Dashboard Insights

- **Churn by Contract:** Month-to-month customers churn at **42.71%**, far higher than one-year (11.28%) or two-year (2.85%) contracts — longer commitments strongly reduce churn.
- **Monthly Charges vs Churn Rate:** Churn rate climbs sharply as monthly charges increase, peaking at **37.04%** for the $80–100 bracket, before dipping slightly for $100+ customers.
- **Payment Method:** Customers using **Electronic check** account for the highest churned count (1,071), far outpacing mailed check, bank transfer, and credit card auto-pay.
- **Internet Service:** **Fiber optic** users churn the most (1,297), compared to DSL (459) and no internet service (113).
- **Tenure Distribution:** Newer customers (0–1 year) make up the largest segment and carry a higher churn risk than long-tenured customers.
- **Gender:** Churn is fairly balanced across gender (49.53% Female vs 50.47% Male), suggesting gender is not a strong churn driver.

## 🧰 Tools & Tech Stack

- **Power BI** – Interactive dashboard, DAX measures, and slicers (Gender, Senior Citizen, Contract, Payment Method, Partner)
- **SQL** – Data cleaning, aggregation, and exploratory queries
- **Dataset** – [Telco Customer Churn dataset](Dataset/Customer_Churn.csv)

## 📂 Project Structure

```
Customer-Churn-Analytics/
├── Dashboard/
│   ├── churn_dashboard.pbix     # Power BI dashboard file
│   └── dashboard.png            # Dashboard preview image
├── Dataset/
│   └── Customer_Churn.csv       # Raw dataset
├── SQL/
│   └── customer_churn.sql       # SQL queries used for analysis
├── LICENSE
└── README.md
```

## 🚀 How to Use

1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/Customer-Churn-Analytics.git
   ```
2. Open `Dashboard/churn_dashboard.pbix` in **Power BI Desktop**.
3. Explore the SQL queries in `SQL/customer_churn.sql` to see the underlying data analysis.

## 📄 License

This project is licensed under the terms specified in the [LICENSE](LICENSE) file.
