-- 1. Total Revenue Analysis
-- 2. Monthly Trend
-- 3. Product Analysis
-- 4. Customer Analysis
-- 5. Region Analysis
-- 6. Segmentation

-- How much revenue and profit are we generating
select sum(Sales) as total_revenue, sum(Profit) as total_profit
from orders;
--TOTAL REVENUE : 2142673.11
--TOTAL PROFIT : 269409.61

-- Insight: Despite generating ₹2.1M in revenue, profit margins remain relatively low, indicating high discounting or cost inefficiencies.

-- How is the business performing over time?
select date_format(Order_Date, '%Y-%m') as month, sum(Sales)
from orders
group by
    month
order by month;

-- Insight: Sales show a clear spike during year-end months, suggesting strong seasonal demand driven by holidays and promotions.

-- Which Products drive Revenue
select Product_Name, sum(Sales) as total_sales
from orders
group by
    Product_Name
order by total_sales desc
limit 10;

-- Insight: Canon imageCLASS 2200 Advanced Copier,
-- Fellowes PB500 Electric Punch Plastic Comb Binding Machine with Manual Bind,
-- Cisco TelePresence System EX90 Videoconferencing Unit,
-- Hewlett Packard LaserJet 3310 Copier,
-- HP Designjet T520 Inkjet Large Format Printer - 24" Color

-- Which products are actually making money?
select Product_Name, sum(Sales), sum(Profit)
from orders
group by
    Product_Name
order by sum(Profit) DESC;

-- Insight: Canon imageCLASS 2200 Advanced Copier,
-- Fellowes PB500 Electric Punch Plastic Comb Binding Machine with Manual Bind,
-- Hewlett Packard LaserJet 3310 Copier,
-- Canon PC1060 Personal Laser Copier,
-- HP Designjet T520 Inkjet Large Format Printer - 24" Color
-- A small group of high-value products contributes disproportionately to total revenue, indicating reliance on key items.

-- Who are our Best Customers
select Customer_ID, sum(Sales) as total_spent
from orders
group by
    Customer_ID
order by total_spent DESC
limit 10;

-- Insight
-- Customer_ID,Total_spent
-- SM-20320	  24516.62
-- TC-20980	  19052.22
-- RB-19360	  15117.35
-- AB-10105	  14473.56
-- SC-20095	  14012.77
-- Top 5 customers alone contribute a significant share of revenue, highlighting customer concentration risk

-- Which region performs best?
select
    Region,
    sum(Sales) as Total_Sales_of_that_Region
from orders
group by
    Region
order by Total_Sales_of_that_Region DESC;

-- Insight : Region : West, Total_Sales : 672852.71
-- The West region dominates sales, contributing the highest revenue, suggesting stronger market presence compared to other regions

-- Customer Segmentation
select
    Customer_ID,
    sum(Sales) as total_spent,
    case
        when sum(Sales) > 10000 then 'High Value'
        when sum(Sales) between 5000 and 10000  then 'Medium Value'
        else 'Low Value'
    end as Customer_Segment
from orders
group by
    customer_ID;

-- Insight : High-value customers represent a critical revenue segment and should be targeted with retention and loyalty strategies.

-- How can we segment customers based on their purchasing behavior (recency, frequency, and spending)?
/* RFM =
R → Recency → How recently customer purchased
F → Frequency → How often they purchase
M → Monetary → How much they spend
*/

select max(Order_Date) from orders;

-- recency
select Customer_ID, datediff('2017-12-30', max(Order_Date)) as recency
from orders
group by
    customer_ID;

-- frequency
select Customer_ID, count(Order_ID) as frequency
from orders
group by
    Customer_ID;

-- Monetary
select Customer_ID, sum(Sales) as monetary
from orders
group by
    Customer_ID;

-- combining everything
select
    Customer_ID,
    datediff('2017-12-30', max(Order_Date)) as recency,
    count(Order_ID) as frequency,
    sum(Sales) as monetary
from orders
group by
    Customer_ID;

-- RFM Segment
select
    Customer_ID,
    datediff('2017-12-30', max(order_Date)) as recency,
    count(Order_ID) as frequency,
    sum(Sales) as monetary,
    case
        when sum(Sales) > 10000
        and count(Order_ID) > 10 then "Best Customers"
        when sum(Sales) > 5000 then "Loyal Customers"
        when datediff('2017-12-30', max(Order_Date)) < 30 then "Recent Customers"
        else "At Risk"
    end as Segment
from orders
group by
    Customer_ID;

-- Insight: At-risk customers identified → re-engagement needed.
-- A segment of customers shows low recency and frequency, indicating churn risk and the need for re-engagement campaigns.