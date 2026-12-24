# Finance Transaction Analysis

## Project Overview

This project focuses on analyzing financial transactions and customer data to understand transaction performance, customer behavior, payment trends, and potential fraud indicators.

The project uses Python for data cleaning and exploratory data analysis, MySQL for data storage and SQL querying, and Power BI for interactive dashboard development.

## Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **Database:** MySQL
- **SQL:** Data analysis and querying
- **Power BI:** Dashboard development and data visualization
- **Jupyter Notebook:** Python analysis

## Dataset Information

The project contains two datasets:

| Dataset | Records | Columns |
|---|---:|---:|
| Customers | 5,000 | 11 |
| Transactions (Raw) | 50,069 | 15 |
| Transactions (Cleaned) | 50,000 | 15 |

## Project Workflow

### 1. Data Cleaning and Preparation – Python

- Loaded customer and transaction datasets using Pandas.
- Checked missing values and duplicate records.
- Identified and handled duplicate transaction IDs.
- Cleaned and prepared datasets for further analysis.

### 2. SQL Analysis – MySQL

- Imported datasets into MySQL.
- Performed data analysis using SQL queries.
- Analyzed transaction status and payment methods.
- Examined customer segments and transaction patterns.
- Investigated fraud indicators and risk scores.

### 3. Dashboard Development – Power BI

- Developed an interactive financial transaction dashboard.
- Created KPI cards to monitor transaction performance.
- Analyzed monthly transaction trends.
- Visualized transaction status and customer segments.
- Used slicers and filters for interactive analysis.

## Key Findings

- Analyzed **50,000 cleaned financial transactions**.
- Total transaction amount: approximately **₹45.54 crore**.
- Successful transactions: **85.74%**.
- Failed transactions: **10.19%**.
- Pending transactions: **4.07%**.
- Retail customers contributed **54.22%** of total transactions.
- **630 transactions (1.26%)** were flagged by the fraud indicator.

**Note:** Fraud-flagged transactions are not necessarily confirmed fraud cases. Total transaction amount should not be interpreted as revenue or profit.

## Power BI Dashboard

The dashboard consists of two pages:

### Page 1: Overview Analysis

- Total transaction amount
- Total transactions
- Monthly transaction trends
- Transaction status distribution
- Customer segment analysis
- State and gender analysis
- Transaction type analysis

### Page 2: Transactions

- Transaction-level details
- Transaction status analysis
- Merchant category analysis
- Interactive filters and slicers
- Detailed transaction exploration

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

## How to Run This Project

1. Clone this repository.
2. Install the required Python libraries:

```bash
pip install -r requirements.txt
```

3. Configure your MySQL database connection using environment variables.
4. Import the datasets into MySQL.
5. Execute the SQL queries from the `sql` folder.
6. Open the Jupyter Notebook to explore the Python analysis.
7. Open the Power BI file to explore the interactive dashboard.

## Project Objective

The objective of this project is to demonstrate practical skills in data cleaning, exploratory data analysis, SQL querying, and business intelligence reporting using financial transaction data.


