# Streamflix-SQL-Analysis

**Project Overview**

StreamFlix is a fictional streaming platform used for this SQL analysis project. The purpose of this project was to analyse subscription revenue, customer cancellations, viewing activity and data quality using SQL. The analysis focused on identifying business trends, understanding customer behaviour and providing recommendations based on the results.

**Author:** Remofilwe Molehabangwe

**Cohort:** January 2026 

**Project:** SQL Project 1

**Dataset**

The project uses a dataset containing three relational tables:
1. Users Table : Contains customer information, subscription plans, monthly prices, account status, signup dates and cancellation dates.
2. Shows Table : Contains information about the shows available on the platform, including show titles and genres.
3. Views Table : Contains viewing activity, including which users watched which shows and how many minutes they watched.

The dataset includes missing values and inconsistent country formatting, which also provided an opportunity to investigate data quality.

**How to Run the Project**

The project was completed using MySQL Workbench.

Follow these steps to run the analysis:

1. Create a database called streamflix in MySQL Workbench.

2. Open and execute streamflix_setup.sql to create and populate the three tables.

3. Open analysis.sql.

4. Make sure the database is selected using USE streamflix;.

5. Execute the queries in analysis.sql to view the results of the analysis.

**Key Findings**

The analysis produced the following three important findings:

1. Revenue: The Premium plan generates the highest monthly revenue at R796, compared with Basic at R297 and Standard at R149. This makes Premium the strongest    plan financially.

2. Customer Churn: The Standard plan has the highest cancellation rate at 75%, followed by Basic at 25%. Premium has a 0% cancellation rate. The Standard plan requires further investigation.

3. Engagement: Drama is the most-watched genre, with 654 total viewing minutes, while Comedy has the lowest viewing time at 88 minutes. The most-watched show is Township Tales, with five plays.

**Skills Demonstrated**

Through this project, I demonstrated and practised the following SQL and data analysis skills:

• SQL queries and data retrieval

• Filtering and sorting data

• Aggregate functions such as COUNT(), SUM() and AVG()

• GROUP BY and HAVING

• SQL JOINs

• Subqueries

• CASE statements

• Data cleaning and data quality checks

• Analysing business performance and customer behaviour

• Interpreting results and developing business

**Project Files**

streamflix_setup.sql

Creates and populates the project database tables.

analysis.sql

Contains the SQL queries used to answer the business questions.

FINDINGS.md

Presents the business findings, insights and recommendations.

PROCESS.md

Documents my approach, challenges and learning experience throughout the project.
