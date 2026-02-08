# SAWA CITI Supermarket - SQL Analysis Project

## 📋 Project Overview

### Business Context
SAWA CITI is a supermarket chain that has multiple branches. Due to having many branches, the department in charge of marketing struggles to make data-driven decisions in order to optimize marketing strategies.

### Data Challenge
Sales data is stored across different branches and there is no central analysis of customer purchase history. Because of this, the marketing team struggles to analyze top products per region and customer purchase frequency in order to segment customers for targeted marketing.

### Expected Outcome
By using SQL JOINs and window functions, SAWA CITI will be able to identify the top products, analyze purchasing frequencies, and design personalized marketing campaigns.

---

## 🎯 Success Criteria

Based on the expected outcomes, I designed measurable goals linked to window functions:

1. **Top 5 products per region** → Using `RANK()` to identify top products in different regions
2. **Running monthly sales total** → Using `SUM() OVER()` to calculate the total monthly sales across all regions
3. **Month-over-month growth** → Using `LAG()` and `LEAD()` to calculate the monthly growth
4. **Customer quartile segmentation** → Using `NTILE(4)` to divide customers into 4 quartiles
5. **Three month moving averages** → Using `AVG() OVER()` to calculate 3 month averages for better planning

---

## 🗄️ Database Schema Design

### Tables Structure

**Customers Table**
- `customer_id` (Primary Key)
- `customer_name`
- `region`

**Transactions Table**
- `transaction_id` (Primary Key)
- `customer_id` (Foreign Key)
- `product_id` (Foreign Key)
- `transaction_date`
- `quantity`
- `amount`

**Products Table**
- `product_id` (Primary Key)
- `product_name`
- `category`
- `price`

### Entity-Relationship Diagram

![ER Diagram](screenshots/er_diagram.png)



---

## 📊 SQL Window Functions Implementation

### Ranking Functions 


**SQL Query**: [sql/partb_ranking.sql](sql/partb_ranking.sql)

**Results**:
![Ranking Functions Results](screenshots/window_ranking.png)

**Interpretation**: 
Using ROW_NUMBER(), RANK(), DENSE_RANK() and PERCENT_RANK() with the JOIN function I was able to find unique rankings of the top products which is helpful to where to prioritise inventory 

---

### Aggregate Window Functions

#### SUM() with ROWS Frame


**SQL Query**: [sql/window_sum_rows.sql](sql/window_sum_rows.sql)

**Results**:
![SUM ROWS Results](screenshots/window_sum_rows.png)

**Business Interpretation**: 
SUM() with rows frame helps with calculating the total of exact transaction rows which tracks cash accumulation to know which products have short term sales

---

#### SUM() with RANGE Frame


**SQL Query**: [sql/window_sum_range.sql](sql/window_sum_range.sql)

**Results**:
![SUM RANGE Results](screenshots/window_sum_range.png)

**Business Interpretation**: 
This groups same day transactions to show daily revenue for comparing days instead of transactions

---

#### AVG() with ROWS Frame


**SQL Query**: [sql/window_avg_rows.sql](sql/window_avg_rows.sql)

**Results**:
![AVG ROWS Results](screenshots/window_avg_rows.png)

**Business Interpretation**: 
The AVG() compares the average between any number of rows which show underlying trends

---

#### AVG() with RANGE Frame


**SQL Query**: [sql/window_avg_range.sql](sql/window_avg_range.sql)

**Results**:
![AVG RANGE Results](screenshots/window_avg_range.png)

**Business Interpretation**: 
Using this I was able to understand the different averages based on the transaction days which would be useful to plan inventory

---

#### MIN() with ROWS & RANGE Frames


**SQL Query**: [sql/window_min.sql](sql/window_min.sql)

**Results**:
![MIN Function Results](screenshots/window_min.png)

**Business Interpretation**: 
MIN() functions help identify the lowest sale values which are used to detect low sales over a period not a one time drop

---

#### MAX() with ROWS & RANGE Frames


**SQL Query**: [sql/window_max.sql](sql/window_max.sql)

**Results**:
![MAX Function Results](screenshots/window_max.png)

**Business Interpretation**: 
The MAX() function shows the sales peak and know how frequently to restock the inventory and know what products for target marketing

---

### Navigation Functions

#### LAG() Function


**SQL Query**: [sql/window_lag.sql](sql/window_lag.sql)

**Results**:
![LAG Function Results](screenshots/window_lag.png)

**Business Interpretation**: 
LAG() was used to compare the different transactions that happened between different periods like months 

---

#### LEAD() Function


**SQL Query**: [sql/window_lead.sql](sql/window_lead.sql)

**Results**:
![LEAD Function Results](screenshots/window_lead.png)

**Business Interpretation**: 
LEAD helps predit customer behavior like average days to the next purchase and forecast how the revenue will be in the future

---

### Distribution Functions

#### NTILE(4) Function


**SQL Query**: [sql/window_ntile.sql](sql/window_ntile.sql)

**Results**:
![NTILE Results](screenshots/window_ntile.png)

**Business Interpretation**: 
NTILE() was used to divide customers into 4 quartiles and know which ones spend the most amount which helps in knowing who to market to

---

#### CUME_DIST() Function


**SQL Query**: [sql/window_cume_dist.sql](sql/window_cume_dist.sql)

**Results**:
![CUME_DIST Results](screenshots/window_cume_dist.png)

**Business Interpretation**: 
I used this to undersatand the value distribution across products to know which products bring in more revenue and at what percentage

---

## 📈 Results Analysis

### Descriptive Analysis (What happened?)
After using SQLJOINs  and window functions I was able to find that rice dominated Nairobi and Mombasa's revenue and the top 3 products generated 78% of the revenue. Revenue grew from 2400 to 14310 

### Diagnostic Analysis (Why did it happen?)
The MAX() function showed that single bulk disproportionately impacted monthly revenue. The MIN() function showed that sales droped in February correlated with inventory shortages of top products. When comparing ROWS vs RANGE frames, the RANGE frame which groups by date showed more stable patterns, indicating that sales volatility was often due to inventory management rather than demand changes.

### Prescriptive Analysis (What should be done?)
Rice inventory should be increased by 40% in Nairobi/Mombasa and  Cooking Oil 30% in Kisumu. A VIP program should be launched for quartile 1. Use 7-day moving averages for inventory decisions and allocate marketing attention to the first and fourth quarltile customers.

---

## 🔗 References


1. Oracle Corporation. (2023). *Oracle Database SQL Language Reference, 19c*. Oracle Help Center. https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/

2. Molinaro, A. (2005). *SQL Cookbook: Query Solutions and Techniques for Database Developers*. O'Reilly Media.

3. SQLZOO Interactive Tutorial: https://sqlzoo.net/

4. W3Schools SQL Tutorial: https://www.w3schools.com/sql/

5. Lecturer's notes on window functions and PLSQL JOINs
---

## ✅ Integrity Statement

**"All sources were properly cited. Implementations and analysis represent original work. No AI-generated content was copied without attribution or adaptation."**

---

## 📁 Project Structure
