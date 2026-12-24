# finance-transaction-analysis
End-to-end Finance Transaction Analysis using Python, MySQL, and Power BI to analyze transaction performance, customer behavior, payment trends, fraud indicators, and risk patterns.

# Finance Transaction Analysis

## Project Overview

This project focuses on analyzing financial transactions and customer data to understand transaction performance, customer behavior, payment trends, and potential fraud indicators.

The project uses Python for data cleaning and analysis, MySQL for data storage and SQL analysis, and Power BI for interactive dashboard development.

## Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **Database:** MySQL
- **SQL:** Data analysis and querying
- **Power BI:** Data visualization and dashboard development
- **Jupyter Notebook:** Python analysis

## Dataset Information

The project uses two datasets:

- **Customers:** 5,000 records and 11 columns.
- **Transactions:** 50,069 raw records, reduced to 50,000 records after data cleaning.

## Project Workflow

1. **Data Cleaning and Preparation**
   - Loaded customer and transaction datasets using Python.
   - Checked missing values and duplicate records.
   - Identified and handled duplicate transaction IDs.
   - Prepared cleaned datasets for further analysis.

2. **SQL Analysis**
   - Stored the datasets in MySQL.
   - Used SQL queries to analyze transaction performance.
   - Examined transaction status, customer segments, payment methods, and fraud indicators.

3. **Power BI Dashboard**
   - Connected the data for visualization.
   - Created KPI cards and interactive charts.
   - Analyzed monthly trends and transaction performance.
   - Added slicers and filters for interactive exploration.

## Key Findings

- Analyzed 50,000 cleaned financial transactions.
- Total transaction amount was approximately ₹45.54 crore.
- Successful transactions accounted for 85.74% of transactions.
- Failed transactions accounted for 10.19%.
- Pending transactions accounted for 4.07%.
- Retail customers contributed 54.22% of total transactions.
- 630 transactions were marked with a fraud indicator.

**Note:** Fraud indicators represent flagged transactions and should not be interpreted as confirmed fraud cases. Total transaction amount is not equivalent to business revenue or profit.

## Power BI Dashboard

The dashboard contains two pages:

### 1. Overview Analysis
- Total transaction amount
- Total transactions
- Customer analysis
- Monthly transaction trends
- Transaction status breakdown
- Payment and customer segment analysis

### 2. Transactions
- Transaction-level details
- Transaction status analysis
- Merchant category analysis
- Interactive filters and slicers

## Repository Structure

```text
finance-transaction-analysis/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   └── finance_transaction_analysis.ipynb
│
├── sql/
│   └── finance_analysis.sql
│
├── powerbi/
│   └── finance_analysis_dashboard.pbix
│
├── images/
│   ├── overview_analysis.png
│   └── transactions.png
│
├── README.md
├── requirements.txt
├── .gitignore
└── .env.example
```

## How to Run the Project

1. Clone this repository.
2. Install the required Python libraries:

```bash
pip install -r requirements.txt
```

3. Configure your MySQL database connection using your local environment variables.
4. Import the datasets into MySQL.
5. Run the SQL queries from the `sql` folder.
6. Open the Jupyter Notebook to explore the Python analysis.
7. Open the Power BI file to explore the dashboard.

## Project Objective

The objective of this project is to demonstrate practical skills in data cleaning, SQL querying, exploratory data analysis, and business intelligence reporting using financial transaction data.
