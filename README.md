

\# UK Business Payments \& Economic Activity Analytics



\## Project Overview



An end-to-end data analytics project examining UK industry-to-industry payment flows during 2025 using Python, SQL Server and Power BI.



The project transforms raw payment data into actionable insights, exploring monthly payment trends, industry performance, transaction volumes, payment concentration and financial relationships between UK industries.



\## Business Objectives



\- Analyse the value and volume of business payments across UK industries.

\- Identify leading paying and receiving industries.

\- Evaluate monthly payment trends and growth patterns.

\- Compare within-industry and between-industry payment activity.

\- Examine net payment flows and industry-level payment concentration.

\- Develop interactive dashboards to support data-driven decision-making.



\## Tools \& Technologies



| Technology | Purpose |

|---|---|

| Python | Data profiling, cleaning and validation |

| Pandas | Data transformation and preparation |

| NumPy | Numerical data processing |

| Jupyter Notebook | Reproducible data preparation |

| SQL Server | Database management and analytical queries |

| T-SQL | Aggregations, joins and advanced analytics |

| Power BI | Interactive dashboards and reporting |

| Power Query | Data transformation and modelling |

| DAX | KPIs and analytical measures |

| Git \& GitHub | Version control and project documentation |



\## Dataset



\*\*Source:\*\* Office for National Statistics (ONS)



\*\*Dataset:\*\* SIC2 Industry-to-industry payment flows, UK: 2019 to 2026, experimental data.



\*\*Release date:\*\* 17 September 2026



\*\*Analysis period:\*\* January–December 2025



\*\*Data providers:\*\* ONS, Vocalink and Pay.UK



\[Official ONS Dataset](https://www.ons.gov.uk/economy/economicoutputandproductivity/output/datasets/industrytoindustrypaymentflowssic2uk/current)



The dataset contains anonymised and aggregated payment information classified using two-digit Standard Industrial Classification (SIC) codes.



\### Dataset Summary



| Metric | Count |

|---|---:|

| Original records | 95,052 |

| Reported records | 74,942 |

| Suppressed records | 15,937 |

| Unavailable records | 4,173 |

| SIC classifications, including unclassified | 89 |

| Final analytical records | 72,868 |



Suppressed and unavailable values were retained in the cleaned dataset with appropriate status indicators rather than being incorrectly replaced with zero.



Unclassified SIC codes and non-reported records were excluded from the final analytical scope.



\## Project Architecture



```mermaid

flowchart TD

&#x20;   A\[ONS Excel Dataset] --> B\[Python Data Profiling]

&#x20;   B --> C\[Data Cleaning and Validation]

&#x20;   C --> D\[SQL-ready CSV Files]

&#x20;   D --> E\[SQL Server Database]

&#x20;   E --> F\[SQL Business Analysis]

&#x20;   E --> G\[Power Query]

&#x20;   G --> H\[Power BI Data Model]

&#x20;   H --> I\[DAX Measures and KPIs]

&#x20;   I --> J\[Interactive Dashboards]

&#x20;   J --> K\[Business Insights]

```



\## Data Preparation and Validation



The Python notebook performs the following operations:



\- Imports the 2025 payment dataset and SIC lookup table.

\- Profiles dataset dimensions and data types.

\- Identifies suppressed and unavailable payment records.

\- Converts payment values and transaction counts into nullable numeric fields.

\- Standardises monthly dates.

\- Preserves leading zeros in SIC codes.

\- Validates payer and payee codes against the SIC lookup table.

\- Checks duplicate records and missing values.

\- Prepares SQL-compatible column names and data types.

\- Exports and validates the cleaned CSV files.

\- Reconciles analytical record counts and payment totals.



\## SQL Analysis



The SQL Server database supports structured analysis through six organised SQL scripts.



| SQL Script | Purpose |

|---|---|

| 01\_database\_setup.sql | Database and table preparation |

| 02\_data\_validation.sql | Data quality and reconciliation |

| 03\_executive\_overview.sql | Core business KPIs |

| 04\_monthly\_analysis.sql | Monthly trends and growth |

| 05\_industry\_analysis.sql | Industry performance and net payment flows |

| 06\_inter\_industry\_analysis.sql | Payment relationships between industries |



The analysis uses SQL techniques including:



\- Joins and aggregations

\- Common Table Expressions (CTEs)

\- Window functions

\- Conditional aggregation

\- CASE expressions

\- Ranking and percentage calculations

\- Month-over-month growth calculations



\## Power BI Data Model



The reporting model uses a central payment fact table supported by industry and date dimensions.



\- Fact\_Payments

\- Dim\_Payer\_Industry

\- Dim\_Payee\_Industry

\- Dim\_Date

\- Dim\_Industry



Separate payer and payee dimensions support directional payment analysis, while DAX measures calculate payment values, transaction volumes, average payment values, net flows and monthly growth.



\## Dashboard Overview



\### 1. Executive Overview



Provides a high-level summary of UK business payment activity.



\- Total payment value

\- Total transaction volume

\- Average payment value

\- Monthly payment trends

\- Leading paying and receiving industries

\- Payment distribution by flow type



!\[Executive Overview](screenshots/01\_executive\_overview.png)



\### 2. Industry Performance Analysis



Examines payment activity across individual industries.



\- Outgoing and incoming payments

\- Net payment flows

\- Industry payment rankings

\- Payment concentration

\- Industry performance summary



!\[Industry Performance](screenshots/02\_industry\_performance.png)



\### 3. Monthly Trends and Growth Analysis



Evaluates changes in payment activity throughout 2025.



\- Highest and lowest monthly payment values

\- January-to-December growth

\- Month-over-month growth

\- Monthly transaction volumes

\- Average payment trends

\- Cumulative year-to-date payments



!\[Monthly Trends](screenshots/03\_monthly\_trends.png)



\### 4. Inter-Industry Payment Analysis



Explores financial relationships between industries.



\- Within-industry and between-industry payments

\- Payment flow matrix

\- Transaction volume distribution

\- Average payment values by flow type

\- Payment relationships between leading industries



!\[Inter-Industry Analysis](screenshots/04\_inter\_industry\_analysis.png)



\## Key Findings



| Business Metric | Result |

|---|---:|

| Total reported payment value | £1.873 trillion |

| Total reported transactions | 386.77 million |

| Average payment value | £4,842 approximately |

| Highest payment month | October 2025 |

| Highest monthly payment value | £165.90 billion |

| Lowest payment month | February 2025 |

| Lowest monthly payment value | £145.25 billion |

| January-to-December growth | 7.57% |

| Between-industry payment share | 85.25% |

| Within-industry payment share | 14.75% |



\### Business Insights



\*\*Industry Payment Concentration\*\*



Financial services recorded approximately £238.01 billion in outgoing payments, making it the leading paying industry within the analytical scope.



\*\*Monthly Payment Trends\*\*



October recorded the highest monthly payment value, while February recorded the lowest. Payment activity increased by 7.57% between January and December 2025.



\*\*Inter-Industry Dependency\*\*



Between-industry payments accounted for 85.25% of reported payment value and 92.89% of reported transaction volume, demonstrating the importance of payment relationships across industries.



\*\*Average Payment Size\*\*



Within-industry payments had an average value of approximately £10,000, compared with approximately £4,400 for between-industry payments.



\*\*Net Payment Flows\*\*



Computer programming recorded a positive net payment flow of approximately £50.42 billion, while public administration recorded a negative net payment flow of approximately £108.94 billion.



Net payment flows represent incoming payments minus outgoing payments and should not be interpreted as industry profitability.



\## Business Applications



The analytical approach demonstrates potential applications in:



\- Economic activity monitoring

\- Industry benchmarking

\- Payment trend analysis

\- Financial flow monitoring

\- Business intelligence reporting

\- Strategic decision support



\## Repository Structure



```text

UK-Business-Payments-Analytics/

│

├── python/

│   └── 01\_data\_profiling\_and\_cleaning.ipynb

│

├── sql/

│   └── final/

│       ├── 01\_database\_setup.sql

│       ├── 02\_data\_validation.sql

│       ├── 03\_executive\_overview.sql

│       ├── 04\_monthly\_analysis.sql

│       ├── 05\_industry\_analysis.sql

│       └── 06\_inter\_industry\_analysis.sql

│

├── screenshots/

│   ├── 01\_executive\_overview.png

│   ├── 02\_industry\_performance.png

│   ├── 03\_monthly\_trends.png

│   └── 04\_inter\_industry\_analysis.png

│

├── requirements.txt

├── .gitignore

└── README.md

```



\## Reproducing the Analysis



\### 1. Clone the repository



Clone this repository using GitHub and navigate to the project directory.



\### 2. Create a Python virtual environment



```bash

python -m venv .venv

```



Activate the environment on Windows:



```cmd

.venv\\Scripts\\activate

```



Install the required dependencies:



```bash

python -m pip install -r requirements.txt

```



\### 3. Download the source dataset



Download the 17 September 2026 release from the official ONS dataset archive.



Create a `data/raw/` directory and place the workbook inside it using the following filename:



```text

industrybusinesspaymentssic2dataset17092026.xlsx

```



\### 4. Run the Python notebook



Open:



```text

python/01\_data\_profiling\_and\_cleaning.ipynb

```



Select the project virtual environment as the notebook kernel and execute all cells.



The notebook generates:



```text

data/processed/payments\_2025\_clean.csv

data/processed/sic\_lookup\_clean.csv

```



\### 5. Configure SQL Server



Create the SQL Server database using the database setup script.



Import the generated CSV files into the corresponding database tables and execute the remaining analytical scripts in numerical order.



Adjust local file paths and database connection settings where necessary.



\### 6. Power BI Reporting



The dashboard was developed using Power BI Desktop, SQL Server, Power Query and DAX.



Dashboard screenshots are included in this repository. The original PBIX file is currently retained locally pending confirmation of dataset redistribution permissions.



\## Data Limitations



\- The source dataset is experimental and subject to methodological improvements.

\- The dataset represents an unweighted sample of aggregated payment activity.

\- Suppressed and unavailable records are excluded from numerical analysis.

\- Unclassified industries are excluded from the final analytical scope.

\- Reported payment values and transaction counts are rounded.

\- Some records contain positive payment values with rounded zero transaction counts.

\- The analysis covers 2025 only and does not establish long-term economic trends.

\- Payment flows should not be interpreted as GDP, revenue or profitability.

\- Findings apply to the reported analytical sample rather than the entire UK economy.



\## Data Attribution



Source: Office for National Statistics, Vocalink and Pay.UK.



Dataset: SIC2 Industry-to-industry payment flows, UK: 2019 to 2026, experimental data, released 17 September 2026.



Crown copyright © 2026.



The original dataset, processed CSV files and Power BI file containing imported data are not redistributed in this repository pending confirmation of applicable permissions.



\## Skills Demonstrated



\- Data profiling and cleaning

\- Exploratory data analysis

\- Data quality assurance

\- Relational database management

\- Advanced SQL analytics

\- Dimensional data modelling

\- DAX calculations

\- Interactive dashboard development

\- Business intelligence reporting

\- Analytical storytelling

\- Technical documentation

\- Git version control



\## Conclusion



This project demonstrates an end-to-end analytics workflow, transforming raw industry payment data into structured, validated and visually accessible business intelligence.



The integration of Python, SQL Server and Power BI enables systematic analysis of payment trends, industry relationships and financial activity within the UK business payment dataset.



\## Author



\*\*Shiva Kumar Reddy Narra\*\*



Data Analytics Portfolio Project



Python | SQL Server | Power BI | Business Intelligence



