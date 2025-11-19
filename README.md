# 📊 Layoffs Dataset – SQL Data Cleaning & Exploratory Data Analysis

This project is a complete SQL practice project where I cleaned and analyzed a dataset of global company layoffs using MySQL..

## 🔧 Tools Used
- **MySQL Workbench**
- SQL (CTEs, Window Functions, Joins, Aggregations)

---

## 🧹 1. Data Cleaning

The data cleaning process includes:

- Creating staging tables  
- Identifying and removing duplicates using `ROW_NUMBER()`  
- Standardizing:
  - company names  
  - industry names  
  - country names  
  - date formats  
- Handling blank and NULL values  
- Filling missing industry values with a self-join  
- Removing irrelevant rows  
- Dropping helper columns  

👉 Full cleaning script:  
**`sql/01_data_cleaning.sql`**

## 📈 2. Exploratory Data Analysis (EDA)

The EDA includes:

- Maximum layoffs  
- Companies with 100% layoffs  
- Layoffs by:
  - company  
  - industry  
  - country  
  - year  
- Monthly layoffs  
- Rolling totals using window functions  
- Ranking top 5 companies per year  

👉 Full EDA script:  
**`sql/02_exploratory_analysis.sql`**

---

## 🎯 Goal

The purpose of this project is to practice real SQL concepts including:

- Data cleaning
- Data manipulation
- Aggregations
- Window functions
- Exploratory analysis

This is one of my first SQL projects as I build my skills in data analytics.



