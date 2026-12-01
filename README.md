# 🛒 E-Commerce Sales & Customer Insights

An end-to-end analytics project on retail e-commerce data: raw Excel data is imported and analysed in **MySQL**, customers are segmented using **RFM analysis**, and the results are presented in an interactive **Power BI dashboard**.

![Dashboard Preview](images/ecommerce_sales_customer_insights.png)

---

## 📌 Project Overview

The goal is to help a retail business understand **what is selling, where, and to whom**, and to identify which customers are the most valuable and which are at risk of leaving. The project answers questions such as:

- How do **sales, profit and orders** change over time?
- Which **regions and products** drive the most revenue?
- Which **customer segments** (Consumer, Corporate, Home Office) make up the customer base?
- Who are the **best customers**, and who is at risk of churning? (RFM segmentation)

**Period analysed:** 02-01-2014 to 30-12-2017

## 📊 Dashboard KPIs

| Total Sales | Total Profit | Total Orders | Profit Margin |
|:---:|:---:|:---:|:---:|
| **2.14M** | **269.41K** | **4,600** | **12.57%** |

## 🔑 Key Insights

### 🌍 Regional performance
| Region | Sales | Share of total |
|---|---|---|
| West | 0.67M | ~31% |
| East | 0.63M | ~29% |
| Central | 0.47M | ~22% |
| South | 0.37M | ~17% |

- **West and East together generate ~61% of total sales**, while **South is the weakest region** and the clearest growth opportunity.

### 📈 Monthly sales trend
- Sales peak in **November, March and September**, with **November the strongest month**.
- **February is the weakest month**, followed by June, so promotions in the slow months could help smooth revenue.

### 🏆 Top revenue-generating products
| Rank | Product | Sales |
|---|---|---|
| 1 | Canon imageCLASS (copier/printer) | 62K |
| 2 | Fellowes PB500 (binding machine) | 27K |
| 3 | Cisco TelePresence | 23K |
| 4 | Hewlett Packard L... | 19K |
| 5 | HP Designjet T52... | 18K |
| 6 | GBC Ibimaster 50... | 18K |
| 7 | HON 5400 Series... | 18K |
| 8 | GBC DocuBind P4... | 18K |

- The **Canon imageCLASS** is the top product by a wide margin, generating more than **2x** the sales of the second-best product.

### 👥 Customer segments
| Segment | Count | Share |
|---|---|---|
| Consumer | 4.76K | 51.78% |
| Corporate | 2.81K | 30.52% |
| Home Office | 1.63K | 17.70% |

- **Consumers make up just over half** of the customer base, followed by Corporate at about 31%.

### 🎯 RFM customer segmentation
| RFM Segment | Customers | Share |
|---|---|---|
| At Risk | 601 | 75.98% |
| Loyal Customers | 92 | 11.63% |
| Recent Customers | 84 | 10.62% |
| Best Customers | small group | ~2% |

- **About 3 in 4 customers fall in the "At Risk" segment**, which points to a strong need for **retention and re-engagement campaigns** (win-back offers, loyalty programs, personalised emails).
- Only a small share are "Best Customers", so converting Loyal and Recent customers into this group is a key opportunity.

### 💡 Business Recommendations
1. Run **win-back campaigns** targeting the At Risk customers.
2. Invest in **South region** marketing and distribution to close the gap with West and East.
3. Plan **promotions for February and June** to reduce seasonal dips.
4. Protect stock and pricing for the **top-selling products**, especially the Canon imageCLASS.
5. Build **loyalty rewards** for Loyal and Recent customers to grow the Best Customers group.

## 🧩 Dashboard Features

- **KPI cards:** Total Sales, Total Profit, Total Orders, Profit Margin
- **Monthly Sales Trend** (line chart)
- **Regional Sales Performance** (bar chart)
- **Top Revenue-Generating Products** (bar chart)
- **Customer Distribution by Segment** (donut chart)
- **RFM Customer Segmentation** (donut chart)
- **Interactive slicers:** Region, Category and Date Range

## 🛠️ Tech Stack

| Layer | Tool |
|---|---|
| Data source | Superstore sample dataset (Excel) |
| Data import & analysis | **MySQL** |
| Customer segmentation | **RFM analysis** (SQL → `customer_rfm.xls`) |
| Visualisation | **Power BI Desktop** (DAX measures, slicers, interactive visuals) |

## 🔄 Project Workflow

1. **Data collection**: Superstore dataset (`data/raw/`)
2. **Data preparation**: cleaned and updated version of the dataset (`data/cleaned/`)
3. **Import into MySQL**: steps documented in `docs/import_process.txt`
4. **SQL analysis**: sales, profit, customer and product queries (`sql/SQL_Analysis.sql`)
5. **RFM segmentation**: Recency, Frequency and Monetary scores per customer (`data/output/customer_rfm.xls`)
6. **Dashboard**: interactive Power BI report (`dashboard/`)

## 📂 Repository Structure

```
ecommerce-sales-customer-insights/
│
├── dashboard/
│   └── ecommerce_sales_customer_insights.pbix
├── data/
    └── superstore_raw.xls
    └── superstore_cleaned.xls
    └── customer_rfm.xls
├── sql/
    └── SQL_Analysis.sql
├── images/
│   └── ecommerce_sales_customer_insights.png
├── .gitignore
└── README.md
```

## ▶️ How to Run This Project

**Prerequisites:** MySQL Server + Workbench, Power BI Desktop (Windows)

1. **Clone the repo**
   ```bash
   git clone https://github.com/likhithajami09/ecommerce-sales-customer-insights.git
   cd ecommerce-sales-customer-insights
   ```
2. **Import the data** into MySQL by following `docs/import_process.txt`.
3. **Run the analysis**: open `sql/SQL_Analysis.sql` in MySQL Workbench and execute it.
4. **Open the dashboard**: open the `.pbix` file in `dashboard/` with Power BI Desktop. If asked, update the data source path to your local copy and click **Refresh**.

## 🧮 SQL Highlights

```sql
-- Example: sales and profit by region
SELECT region,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY region
ORDER BY total_sales DESC;
```

> Replace with your own queries from `SQL_Analysis.sql` (use your real table and column names).

## 👥 RFM Segmentation Method

| Metric | Meaning |
|---|---|
| **Recency** | How recently the customer last purchased |
| **Frequency** | How often they purchase |
| **Monetary** | How much they spend |

Each customer is scored on all three metrics and grouped into segments: **Best Customers, Loyal Customers, Recent Customers and At Risk**. Results are in `data/output/customer_rfm.xls` and visualised in the dashboard.

## 🎥 Demo

📹 **Project walkthrough video:** [Watch here](https://lnkd.in/p/dhf2fBXF)

## 🙏 Data Credit

Dataset: Superstore sample data (publicly available sample dataset).

## 👩‍💻 Author

**Likhitha Jami** — Data Analyst | AI/ML Engineer | Business Analyst

📫 [likhithajami09@gmail.com](mailto:likhithajami09@gmail.com) · 🐙 [GitHub](https://github.com/likhithajami09)

⭐ If you found this project useful, consider giving it a star!
