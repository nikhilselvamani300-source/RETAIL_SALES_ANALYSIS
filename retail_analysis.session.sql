
/*create table if not exists retail_data (
    Order_ID varchar(20) primary key,
    Order_Date date,
    Customer_ID varchar(20),
    Region varchar(255),
    City varchar(255),
    Category varchar(255),
    Product varchar(255),
    Quantity int,
    Unit_Price decimal(10, 2),
    Discount_Percent decimal(10, 2),
    Gross_Sales decimal(10, 2),
    Discount_Amount decimal(10, 2),
    Net_Sales decimal(10, 2),
    Payment_Method varchar(255),
    Sales_Channel varchar(255),
    Salesperson_ID varchar(20),
    Shipping_Days int,
    Returned boolean
);
--Order_ID,Order_Date,Customer_ID,Region,City,Category,Product,Quantity,Unit_Price,Discount_Percent,Gross_Sales,Discount_Amount,Net_Sales,Payment_Method,Sales_Channel,Salesperson_ID,Shipping_Days,Returned
--copying the required information from dataset to the database
COPY retail_data (Order_ID, Order_Date, Customer_ID, Region, City, Category, Product, Quantity, Unit_Price, Discount_Percent, Gross_Sales, Discount_Amount, Net_Sales, Payment_Method, Sales_Channel, Salesperson_ID, Shipping_Days, Returned)
FROM 'D:\Retail_sales_analysis\retail_sales_project_dataset.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);*/
--Display all records from the sales table
--select * from retail_data;

--Find orders with Net_Sales greater than ₹5,000
--select * from retail_data where Net_Sales > 5000;

--Display all orders from the South region.
--select * from retail_data where region = 'South';

--Find orders placed during January 2025
--select * from retail_data where (EXTRACT(month from Order_Date) = 1) AND (EXTRACT(year from Order_Date) = 2025);

--Find the top 10 orders with the highest value orders
--select * from retail_data ORDER BY Net_Sales DESC limit 10;

--Aggregate functions

--Calculate the total revenue generated from all orders
--select sum("net_sales") as TotalRevenue from retail_data;

--Calculate the average value of orders
--select AVG("net_sales") as AverageValue from retail_data;

--Find Total Quantity, Total Gross Sales, Total Discount Amount, and Total Net Sales from the retail_data table
--select sum("quantity") as TotalQuantity, sum("gross_sales") as TotalGrossSales, sum("discount_amount") as TotalDiscountAmount, sum("net_sales") as TotalNetSales from retail_data;

--Find orders placed during January 2025
--select count("order_id") as Totalorders from retail_data;

--Find the maximum and minimum value of Net_Sales from the retail_data table
--select max("net_sales") as MaximumValue,min("net_sales") as MinimumValue from retail_data;


--Groupby and having clause

--Grouping revenue based on each region
--SELECT region,sum(net_sales) from retail_data GROUP BY region;

--Grouping revenue based on product
--SELECT product, sum(net_sales) as total_revenue from retail_data GROUP BY product;

--Groupping based on payment method 
--select Payment_Method,count(order_id) as No_Of_Orders from retail_data GROUP BY payment_method;

--usin both grouping and having clause to find the revenue based on category
--select category,sum(net_sales) as revenue  from retail_data  GROUP BY category HAVING sum(net_sales) > 100000;

--select top customers who regurely placed orders
--select Customer_ID,count(order_id) as orders_placed from retail_data GROUP BY customer_id HAVING count(order_id) > 5;

--ADVANCED SQL


/*select Customer_ID,sum(net_sales) as total_spending  from retail_data
 Group by customer_id
  order by sum(net_sales)
  desc limit 5;
*/

/*SELECT EXTRACT(MONTH from Order_Date)
 as monthly,sum(net_sales) as sales  from retail_data
Group by monthly  
ORDER BY monthly
*/

/*
WITH product_sale AS
(
     SELECT  product,category,
    SUM(quantity) AS total
    FROM retail_data
    GROUP BY category, product
),
rank_product AS
(
    SELECT
        *,
        RANK() OVER (
            PARTITION BY category
            ORDER BY total DESC
        ) AS rnk
    FROM product_sale
)
SELECT
    category,
    product,
    total
FROM rank_product
WHERE rnk = 1
ORDER BY category;
*/

--Calculate the return percentage for each region.

/*SELECT
    region,
    COUNT(*) FILTER (WHERE returned = TRUE) AS returned_orders,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) FILTER (WHERE returned = TRUE) * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS return_percentage
FROM retail_data
GROUP BY region
ORDER BY return_percentage DESC;
*/

--Calculate average shipping days for each region.
/*select region,round(avg(Shipping_Days),2) AS
avg_shippingday
 from retail_data GROUP BY region;
*/

--Rank products based on revenue using the RANK() window function.

/*SELECT
    product,
    SUM(net_sales) AS revenue,
    RANK() OVER (
        ORDER BY SUM(net_sales) DESC
    ) AS product_rank
FROM retail_data
GROUP BY product;
*/
-- Calculate each region's percentage contribution to total revenue
/*SELECT region,round(sum(net_sales)*100
/sum(sum(net_sales))over() )as percentage
 from retail_data
  group by region;
*/


-- Calculate running monthly revenue using a window function.
/*WITH monthly_sales AS
(
    SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(net_sales) AS monthly_revenue
    FROM retail_data
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT
    month,
    monthly_revenue,
    SUM(monthly_revenue)OVER (
    ORDER BY month
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_revenue
FROM monthly_sales
ORDER BY month;
*/

--Find the second-highest revenue-generating product.
/*SELECT product,sum(net_sales) as revenue
from  retail_data 
GROUP BY product
order BY revenue desc OFFSET  1 limit 1;
*/

--Find the top salesperson in each region.
/*with salesperson AS
 (
    SELECT region,
    Salesperson_ID,
    sum(net_sales) as total
    from retail_data
    GROUP BY region,salesperson_id
),
rank_sp as
(
   SELECT *,rank()over(
    PARTITION BY region
    ORDER BY total DESC
   ) as rnk 
   from salesperson
)
select region,salesperson_id
from rank_sp where rnk=1
order by region;  
*/
