Telco Customer Churn Analysis

End-to-end churn analysis on the IBM Telco Customer Churn dataset (7,043 customers, 21 raw columns), built as the final project of the NTI / ITIDA internship. The project covers data cleaning and EDA in Python, business questions in SQL, pivot-based analysis in Excel, and an interactive Power BI dashboard with a retention "what-if" scenario.

Key Findings
Metric	Value
Customers	7,043
Churned customers	1,869
Overall churn rate	26.5%
Contract type is the strongest driver: month-to-month 42.7%, one-year 11.3%, two-year 2.8%.
New customers leave most: 48.3% churn in months 0–11, falling to 6.7% after 60 months.
Fiber optic customers churn at 41.9%, versus 19.0% for DSL and 7.4% for customers with no internet service.
Electronic check users churn at 45.3%, about 3x the automatic-payment methods (15–17%).
Support services matter: customers without Tech Support churn at 31.2% vs 15.2% with it; without Online Security 31.3% vs 14.6%.
Gender has almost no effect (26.9% female vs 26.2% male); senior citizens churn at 41.7% vs 23.6%.
Churned customers pay more on average ($74.44/month vs $61.27).
Repository Structure
Final Project/
├── DataSet/
│   ├── raw/WA_Fn-UseC_-Telco-Customer-Churn.csv   # original dataset
│   └── clean/telco_clean.csv                      # output of the Python notebook
├── python.ipynb        # cleaning, feature engineering, EDA charts
├── Telco_SQL.sql       # 19 business queries (T-SQL)
├── Excel.xlsx          # pivot tables + dashboard sheet
├── Powe BI.pbix        # interactive 6-page dashboard
├── README.md
└── DOCUMENTATION.md    # full project documentation
Tech Stack

Python (pandas, numpy, matplotlib, seaborn) · SQL Server (T-SQL) · Microsoft Excel · Power BI Desktop

How to Run
Python: open python.ipynb and update the two file paths in the second cell (df and CLEAN_PATH) to your local copy of the repo. Running all cells regenerates DataSet/clean/telco_clean.csv.
SQL: import telco_clean.csv into SQL Server as a table named telco_clean, then run Telco_SQL.sql.
Excel: open Excel.xlsx (pivot tables in Sheet1, summary in Dashboard).
Power BI: open Powe BI.pbix in Power BI Desktop. If the data source path is broken, use Transform data → Data source settings and point it to DataSet/clean/telco_clean.csv.
Dashboard Pages

Telco (cover) · Home · Services · Billing · Customer Profile · Solutions (retention what-if)

See DOCUMENTATION.md for the full methodology, data dictionary, SQL query index and recommendations.

Dataset

IBM Telco Customer Churn sample dataset (Kaggle: blastchar/telco-customer-churn).
