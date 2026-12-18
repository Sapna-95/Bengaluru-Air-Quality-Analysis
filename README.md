# Bengaluru Air Quality Analysis

### An End-to-End Data Analytics Project Using Python, MySQL and Power BI

## Project Overview

This project focuses on analysing hourly Air Quality Index (AQI) data from three monitoring stations in Bengaluru, India: Peenya, Central Silk Board and Jayanagar 5th Block.

The objective is to understand air quality patterns across different locations and time periods through data cleaning, exploratory data analysis, SQL queries and interactive visualisation.

The project demonstrates an end-to-end data analytics workflow, from raw data preprocessing to dashboard development and reporting.

## Project Highlights

- **Total Records:** 101,804 hourly AQI observations
- **Monitoring Stations:** 3
- **Locations:** Peenya, Central Silk Board and Jayanagar 5th Block
- **Overall Average AQI:** 73.70
- **Maximum Recorded AQI:** 500

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas & NumPy | Data manipulation |
| Jupyter Notebook | Data inspection and analysis |
| MySQL | Data storage and SQL analysis |
| Power BI | Interactive dashboard development |
| Microsoft Word | Project documentation |

## Project Structure

```text
Bengaluru-Air-Quality-Analysis/
│
├── 01_Data/
│   └── Cleaned_Data.csv
│
├── 02_Python/
│   └── 01_Data_Inspection.ipynb
│
├── 03_MySQL/
│   └── 02_AQI_Analysis_Queries.sql
│
├── 04_PowerBI/
│   ├── Dashboard.pbix
│   └── Dashboard.png
│
├── 05_Documentation/
│   └── Project_Report.pdf
│
└── README.md
```

## Dataset Description

The project uses the Bengaluru Hourly Air Quality Reports dataset published on OpenCity.

The dataset is associated with the Karnataka State Pollution Control Board (KSPCB), with the CPCB air quality portal identified as the original source.

**Data Source:** [OpenCity – Bengaluru Hourly Air Quality Reports](https://data.opencity.in/dataset/bengaluru-hourly-air-quality-reports)

The cleaned datasets contain the following records:

| Monitoring Station | Records |
|---|---:|
| Central Silk Board | 53,843 |
| Peenya | 42,002 |
| Jayanagar 5th Block | 5,959 |
| **Total** | **101,804** |

## Project Workflow

### 1. Data Inspection and Cleaning – Python

- Inspected the original station-level CSV files.
- Standardised date, hour, station and AQI columns.
- Reshaped the datasets into a consistent long format.
- Combined the three station datasets.
- Checked missing values, duplicate records and data coverage.
- Retained AQI readings of 500 for further interpretation.

### 2. Exploratory Data Analysis and SQL – MySQL

Performed SQL analysis to understand:

- Station-wise average, minimum and maximum AQI.
- Monthly and yearly AQI trends.
- AQI category distribution.
- Hourly and weekday patterns.
- Morning, afternoon, evening and night comparisons.
- Data completeness and station coverage.
- Highest and lowest recorded AQI values.

### 3. Interactive Dashboard – Power BI

Developed an interactive dashboard containing:

- Key performance indicator (KPI) cards.
- Average AQI comparison across stations.
- Monthly and yearly AQI trends.
- Hourly and weekday patterns.
- AQI category distribution.
- Station and date filters.
- Data coverage summaries.

## Key Findings

1. The overall average AQI across all available observations is **73.70**.
2. Peenya has an average AQI of **78.03**, followed by Jayanagar at **75.84** and Central Silk Board at **70.08**.
3. Evening has the highest average AQI across all three stations.
4. Peenya has the highest evening average AQI at **93.05**.
5. A total of **190 observations** have an AQI value of 500.
6. The combined dataset contains **3,496 complete station-days**, where a complete station-day represents 24 hourly readings.

*Note: Station datasets cover different date ranges, so station averages should not be treated as a direct comparison over an identical period.*

## Data Limitations

- The three monitoring stations have different observation periods.
- Some dates have fewer than 24 hourly readings.
- AQI readings of 500 were retained and require source-level verification.
- The analysis is descriptive and does not establish the causes of air quality changes.
- Jayanagar data in the cleaned dataset begins on 20 April 2023.

## Project Documentation

The complete project report is available in the `05_Documentation` folder. It includes the project methodology, analysis results, key findings, limitations and conclusion.

## Future Scope

- Perform station comparisons over a common date range.
- Extend the analysis with additional monitoring stations.
- Include pollutant-specific data such as PM2.5 and PM10.
- Explore time-series forecasting of AQI.
- Automate data collection and dashboard refresh.

## Conclusion

This project demonstrates an end-to-end data analytics workflow using Python, MySQL and Power BI. It transforms raw hourly air quality observations into meaningful analytical results and an interactive dashboard.

Through this project, practical experience was gained in data preprocessing, SQL analysis, exploratory data analysis, data quality assessment and data visualisation.

## Author

**Data Analytics Portfolio Project**

Tools: Python | MySQL | Power BI

---

*Dataset source: OpenCity – Bengaluru Hourly Air Quality Reports. Associated organisation: KSPCB. Original source: CPCB.*
