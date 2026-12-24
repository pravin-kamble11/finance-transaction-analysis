# Finance Transaction Analysis

## Project Overview

This project focuses on analyzing financial transaction data to understand transaction performance, customer behavior, banking channel usage, fraud indicators, and financial risk patterns.

The project follows an end-to-end data analytics workflow using Python, MySQL, and Power BI.

It includes data inspection, data cleaning, exploratory data analysis (EDA), SQL-based business analysis, and an interactive Power BI dashboard.

## Project Objectives

- Analyze overall transaction performance and trends.
- Identify frequently used transaction types and banking channels.
- Evaluate transaction success, failure, and pending rates.
- Analyze fraud indicators and transaction risk scores.
- Understand transaction behavior across customer segments.
- Identify transaction patterns across states and occupations.
- Investigate missing values, duplicate records, and date inconsistencies.
- Present key findings through an interactive Power BI dashboard.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| MySQL | Data storage and SQL analysis |
| SQLAlchemy | Python-to-MySQL connection |
| Power BI | Interactive dashboard and reporting |
| Jupyter Notebook | Python development environment |

## Dataset Overview

The project uses two datasets.

### 1. Customers Dataset

Contains 5,000 customer records and 11 columns.

Key fields include:

- Customer ID
- First Name
- Last Name
- Gender
- Date of Birth
- City
- State
- Occupation
- Customer Segment
- Annual Income
- Join Date

### 2. Transactions Dataset

The raw dataset contains 50,069 transaction records and 15 columns.

The cleaned dataset contains 50,000 transaction records.

Key fields include:

- Transaction ID
- Transaction Date
- Account ID
- Customer ID
- Transaction Type
- Channel
- Merchant Category
- Amount
- Fee Amount
- Tax Amount
- Currency
- Transaction Status
- Fraud Indicator
- Risk Score
- Reference Number

**Dataset source:** Add the original dataset source or explain how the data was generated. Do not claim that it is synthetic unless that is confirmed.

## Project Workflow

### 1. Data Inspection and Cleaning — Python

The datasets were inspected using Pandas to understand their structure, data types, missing values, duplicate records, and inconsistent values.

Key cleaning activities:

- Checked duplicate records and duplicate transaction IDs.
- Removed 69 duplicated transaction IDs after investigating the repeated records.
- Standardized channel names and corrected a confirmed channel spelling inconsistency.
- Standardized currency capitalization.
- Converted transaction dates and customer dates into datetime format.
- Investigated missing fee values and retained unresolved missing values instead of assuming replacement amounts.
- Investigated negative transaction amounts and unusually high values.
- Checked transactions occurring before the recorded customer joining date.

Final dataset:

- Customers: 5,000 records.
- Transactions: 50,000 records.
- Remaining missing fee values: 23.

### 2. Exploratory Data Analysis — Python

Exploratory analysis was performed to understand transaction patterns and customer behavior.

The analysis covered:

- Transaction amount distribution.
- Transaction volume and value by transaction type.
- Monthly transaction trends.
- Weekday and day-of-month activity.
- Banking channel usage.
- Transaction status distribution.
- Channel failure rates.
- Fraud-flag distribution.
- Risk score comparison.
- Fraud-flag rates by transaction type and channel.
- Customer segment analysis.
- Occupation and gender comparisons.
- Geographic transaction analysis.
- Fee and tax relationships.
- Potential transaction outliers.
- Customer joining-date inconsistencies.
- Transaction behavior by status.

### 3. SQL Analysis — MySQL

SQL was used to perform business-focused analysis and answer 20 analytical questions.

Topics included:

- Overall transaction KPIs.
- Duplicate transaction identification.
- Transaction status and fraud distribution.
- Transaction type and channel performance.
- Channel success rates.
- Transaction type failure rates.
- Fraud rates by transaction type.
- Average risk scores by channel.
- Monthly transaction trends.
- Weekday transaction activity.
- Customer segment analysis.
- State-wise transaction analysis.
- Occupation-based analysis.
- Above-average transactions.
- Customer segment ranking using DENSE_RANK().
- Top five customers by transaction value.
- Month-over-month comparison using LAG().
- Transactions occurring before customer joining dates.

SQL concepts used:

- SELECT, WHERE, GROUP BY, ORDER BY
- Aggregate functions
- CASE statements
- JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- DENSE_RANK()
- LAG()

### 4. Power BI Dashboard

An interactive Power BI report was developed with two pages.

#### Page 1: Overview Analysis

The overview page provides:

- Transaction KPI cards.
- Monthly transaction amount trends.
- Transaction status distribution.
- Transaction amount by customer segment.
- State-wise transaction amount.
- Gender-wise transaction amount.
- Transaction type summary.

#### Page 2: Transactions

The transaction details page provides:

- Transaction-level information.
- Customer details.
- Transaction type and status.
- Transaction amount, fees, and taxes.
- Customer segment and geographic information.

Interactive slicers allow users to explore the report using year, occupation, merchant category, and dynamic metric selections.

## Key Business Insights

The following findings are based on the cleaned dataset of 50,000 transactions.

| Metric | Result |
|---|---:|
| Total Transactions | 50,000 |
| Unique Transacting Customers | 3,983 |
| Total Transaction Amount | ₹45.54 Cr |
| Average Transaction Amount | ₹9,107.82 |
| Successful Transactions | 85.74% |
| Failed Transactions | 10.19% |
| Pending Transactions | 4.07% |
| Fraud-Flagged Transactions | 630 |
| Fraud-Flag Rate | 1.26% |

### Additional Findings

**Customer Segments**

- Retail customers accounted for 54.22% of transaction volume.
- Premium customers accounted for 18.42%.

**Banking Channels**

- Branch recorded the highest transaction count.
- ATM had the highest failure rate at 10.86%.
- Net Banking had the lowest failure rate at 9.59%.

**Fraud and Risk**

- 630 transactions were flagged as potentially fraudulent.
- The average risk score for flagged transactions was 82.94.
- The average risk score for non-flagged transactions was 35.49.

**Data Quality**

- 9,333 transactions (18.67%) were dated before the associated customer's recorded joining date.
- This issue affected 1,382 customers and requires further investigation.

*Note: Fraud indicators represent flagged records, not confirmed fraud. Total transaction amount represents recorded transaction value, not revenue or profit.*

## Dashboard Preview

### Overview Analysis

![Overview Analysis](images/overview_analysis.png)

### Transactions

![Transactions](images/transactions.png)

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
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

## How to Run the Project

### 1. Clone the Repository

```bash
git clone <your-repository-url>
```

### 2. Install Required Libraries

```bash
pip install -r requirements.txt
```

### 3. Run the Python Notebook

Open the notebook located in:

```text
notebooks/finance_transaction_analysis.ipynb
```

Run the notebook to inspect, clean, and analyze the datasets.

### 4. MySQL Database Setup

- Install and start MySQL.
- Create a database named `finance_analytics`.
- Configure your database credentials using environment variables.
- Import the cleaned customer and transaction datasets.
- Execute the SQL queries from `sql/finance_analysis.sql`.

The SQL script uses MySQL syntax and features including CTEs and window functions.

### 5. Open the Power BI Dashboard

Open:

```text
powerbi/finance_analysis_dashboard.pbix
```

Use the report pages and slicers to explore transaction performance and customer behavior.

## Limitations and Data Quality Notes

- Missing fee values were retained because a reliable replacement rule was not established.
- Negative transaction amounts were identified and require business-context validation.
- Transactions dated before customer joining dates were flagged for investigation.
- Fraud indicators should not be interpreted as confirmed fraud cases.
- Transaction amount should not be interpreted as revenue or profit.

## Author

Pravin Kamble

Data Analytics Project

Tools: Python | MySQL | Power BI
