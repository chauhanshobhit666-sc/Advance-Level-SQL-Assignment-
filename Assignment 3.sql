Select * From tata_tb1;
Select * From tata_tb2;

#Question 1- Write a query to calculate the total records in both tables?
Select count(*) from tata_tb1;
Select count(*) from tata_tb2;



#Question 2 - Write a query to calculate the total unique count of customers?
Select count(distinct CustomerName) from tata_tb1;



#Question 3 - Write a query to fetch the oldest order date and latest order date?
Select MIN(OrderDate) from tata_tb1;
Select MAX(OrderDate) from tata_tb1;                             



#Question 4 - Write query to get years in table?
Select Distinct Year(OrderDate) from tata_tb1;



#Question 5 - Write a query to get the no. of regions and display the region names?
Select Region, count(distinct Region) from tata_tb1
Group by Region;



#Question 6 - Write a query to get the no. of countries and display the country names?
Select Country, count(distinct Country) from tata_tb1
Group By Country;



#Question 7 - Write a query to get the no. of states and display the state names?
Select State, count(distinct State) from tata_tb1                                   #This is one way to do it but it oes not give the exact results as desired.
Group By State;
#OR
Select distinct State from tata_tb1;                                                #This is another way to do it but for this we have to write two different queries.
Select count(distinct State) from tata_tb1;



#Question 8 - Write a query to get the no. of cities and display the city names?
Select City, count(distinct City) from tata_tb1                                     #Same as the above queries either we can do it separatley to get exact results or do it like this.
Group By City;



#Question 9 - Write a query to calculate the total count of customers?
Select count(distinct CustomerName) from tata_tb1;



#Question 10 - Write a query to calculate the total count of products?
Select count(distinct ProductName) from tata_tb2;



#Question 11 - Write a query to calculate total sales, total profit and total order quantity?
Select sum(Sales) as Total_Sales, Sum(Profit) as Total_Profit, sum(OrderQuantity) as Total_OrderQuantity 
From tata_tb2;



#Question 12 - Write a query to calculate the total sales amount for each category. Display the category, total sales, and total order qty and order by total sales from highest to lowest?
Select Category, sum(Sales) as Total_Sales, sum(OrderQuantity) as Total_Quantity from tata_tb2
Group by Category
Order By Total_Sales Desc;



#Question 13 - Write a query to calculate the total profit amount for each category. Display the category, total profit, and total order qty and order by total profit from highest to lowest?
Select Category, sum(Profit) as Total_Profit, sum(OrderQuantity) as Total_Quantity from tata_tb2
Group by Category
Order By Total_Profit Desc;



#Question 14 - Write a query to fetch the subcategories where total sales are greater than 100000?
Select SubCategory, sum(Sales) as Total_Sales from tata_tb2
Group By SubCategory
Having Total_Sales > 100000
Order By Total_Sales Desc;



#Question 15 - Write a query to fetch the products where total profit is greater than 1000?
Select ProductName, sum(Profit) as Total_Profit from tata_tb2
Group By ProductName
Having Total_Profit > 1000
Order By Total_Profit Desc;



#Question 16 - Write a query to get the total sales and total profit for Office Supplies category?
Select Category, sum(Sales) as Total_Sales, sum(Profit) as Total_Profit from tata_tb2
Where Category = 'Office Supplies'
Group By Category;



#Question 17 - Write a query to get the total sales and total profit for Furniture category and the Tables and Bookcases sub-categories?
Select Category, SubCategory, sum(Sales) as Total_Sales, sum(Profit) as Total_Profit from tata_tb2
Where Category = 'Furniture' and SubCategory = 'Bookcases'
Group By Category, SubCategory;



#Question 18 - Write a query to get the total sales and total profit for Technology category and the Accessories, Copiers, Phones sub-categories ?
Select Category, SubCategory, sum(Sales) as Total_Sales, sum(Profit) as Total_Profit from tata_tb2
Where Category = 'Technology' and SubCategory in ('Accessories', 'Copiers', 'Phones')
Group By Category, SubCategory;



#Question 19 - Write a query to get total sales and total profit by Region, Segment?
Select a.Region, a.Segment, sum(b.Sales), sum(b.Profit) from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID
Group by a.Region, a.Segment;



#Question 20 - Write a query to get total sales and total profit by Country, State and city?
Select a.Country, a.State, a.City, sum(b.Sales) as Total_Sales, sum(b.Profit) as Total_Profit from tata_tb1 a 
Join tata_tb2 b On a.OrderID = b.OrderID
Group by a.Country, a.State, a.City;



#Question 21 - Write a query to get total sales and total orderqty by CustomerName sort it by totalsales from highest to lowest?
Select a.CustomerName, sum(b.Sales) as Total_Sales, sum(b.OrderQuantity) as Total_OrderQuantity from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID
Group by a.CustomerName
Order by Total_Sales Desc;



#Question 22 - Identify the top 5 products with the highest sales (by sales amount). Show the product name, total sales, and total qty?
Select ProductName, sum(Sales) as Total_Sales, sum(OrderQuantity) as Total_OrderQuantity from tata_tb2
Group by ProductName
Order by Total_Sales Desc
Limit 5;



#Question 23 - Write a query to get total sales by City having sales greater than 2000?
Select a.City, sum(b.Sales) as Total_Sales from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID
Group by a.City
Having Total_Sales > 2000;



#Question 24 - Write a query to get total sales by CustomerName having sales greater than 3000?
Select a.CustomerName, sum(b.Sales) as Total_Sales from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID
Group by a.CustomerName
Having Total_Sales > 3000;



#Question 25 - Write a query to get total sales and total profit by shipmode?
Select a.ShipMode, sum(b.Sales) as Total_Sales from tata_tb1 a 
Join tata_tb2 b On a.OrderID = b.OrderID
Group By a.ShipMode;



#Question 26 - Write a query to get total sales for North and central region?
Select a.Region, sum(b.Sales) as Total_Sales from tata_tb1 a 
Join tata_tb2 b On a.OrderID = b.OrderID
Where a.Region in ('North', 'Central')
Group By a.Region;



#Question 27 - Write a query to get total sales and total profit for Italy and Spain countries?
Select a.Country, sum(b.Sales) as Total_Sales, sum(b.Profit) as Total_Profit from tata_tb1 a 
Join tata_tb2 b On a.OrderID = b.OrderID
Where a.Country in ('Italy', 'Spain')
Group By a.Country;



#28 - Write a query to get the total sales and total profit for each year?
Select year(a.OrderDate) as Year, sum(b.Sales) as Total_Sales, sum(b.Profit) as Total_Profit from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID
Group By Year;



#29 - Find the top 10 customers who spent the most across all transactions. Display the customer name, total amount spent, and number of orders placed?
Select * From (Select *, Dense_Rank() Over(Order By Total_Spent Desc) as RNK from 
(Select (a.CustomerName), sum(b.Sales) as Total_Spent, sum(b.OrderQuantity) as Total_Orders_Placed from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID 
Group By a.CustomerName) A) B
Where RNK <= 10;



#30 - Write a query to find which products are most preferred by customers based on the total sales. Display customer name, favorite product (top 3 products per each customer), and total sales on that product?
Select * From (
(Select *, Dense_Rank() Over(Partition by CustomerName Order By Total_Sales Desc) as RNK from (
Select a.CustomerName, b.ProductName, sum(b.Sales) as Total_Sales from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID 
Group By a.CustomerName, b.ProductName
Order by a.CustomerName) X))Y
Where RNK <= 3;



#31 - Write a query to get 7th rank customer name based on total sales? Display customer name, sales amount and rank.
Select * From 
(Select *, Dense_Rank () Over(Order By Total_Sales Desc) As RNK from 
(Select a.CustomerName, Sum(b.Sales) as Total_Sales from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID
Group By a.CustomerName) X)Y
Where RNK = 7;



#32 - Write query to get total sales and total profit between year 2011 and 2013?
Select Year(a.OrderDate) as Year, Sum(b.Sales) as Total_Sales, Sum(b.Profit) as Total_Profit from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID
Group By Year(a.OrderDate)
Having Year between 2011 and 2013;



#33 - Write a query to get total sales, total profit and total order qty by country, state, category and sub-category?
Select a.Country, a.State, b.Category, b.Subcategory, Sum(b.Sales) As Total_Sales, Sum(b.Profit) as Total_Profit, Sum(b.OrderQuantity) As Total_Order_Quantity From tata_tb1 a 
Join tata_tb2 b on a.OrderID = b.OrderID 
Group By a.Country, a.State, b.Category, b.Subcategory
Order By Country;



#34 - Write stored procedure to get top 10 customers based on total sales?
Delimiter &&(
Create Procedure Top_N_Customers (In N Int)
Begin
Select * From 
(Select *, Dense_Rank () Over(Order By Total_Sales Desc) As RNK from 
(Select a.CustomerName, Sum(b.Sales) as Total_Sales from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID
Group By a.CustomerName) X)Y
Where RNK <= N;
End;)
&&


Call Top_N_Customers (10);



#35 - Create a virtual table (view) by using OrderID, OrderDate, CustomerName, Region, country, sales, profit and order qty?
Create View SAMPLE_TABLE AS (
Select a.CustomerName, a.OrderID, a.OrderDate, a.Region, a.COuntry, b.Sales, b.Profit, b.OrderQuantity from tata_tb1 a
Join tata_tb2 b On a.OrderID = b.OrderID);



#36 - Create a stored procedure to get region sales?
Delimiter &&(
Create Procedure Region_Sales (In Region Varchar (100))
Begin
Select a.Region, Sum(b.Sales) as Total_Sales from tata_tb1 a 
Join tata_tb2 b On a.OrderID = b.OrderID
Where a.Region = Region
Group By a.Region;
End;)
&&


Call Region_Sales ('North');





