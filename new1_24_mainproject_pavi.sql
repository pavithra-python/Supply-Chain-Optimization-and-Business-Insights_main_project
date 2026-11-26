create database supply_chainproject;
use supply_chainproject;
drop  database supply_chainproject ;    

Create Table product_table(
product_ID varchar(25) primary key,
SKU varchar(25),
product_Name varchar(25),
category varchar(25),
Subcategory varchar(25),
Unit varchar(10),
Unit_Cost  decimal(20,10),
Standard_Price decimal(20,10),
Launch_Date  date);

Create Table Supplier_table(
Supplier_ID varchar(25) primary key,
Supplier_Name varchar(25),
Country varchar(10),
Regoin varchar(10),
On_Time_Delivery_Rate decimal(20,10),
Certification_Level varchar(20),
Preferred_Supplier_Flag int);

Create Table Order_table(
Product_Order_ID varchar(25),
Supplier_ID varchar(25),
Raw_Material_ID varchar(25),
Order_Date date,
Order_Quantity int,
Unit_Cost decimal(20,10),
Delivery_Date_Planned date,
Delivery_Date_Actual date,
Total_Cost decimal(20,10),
foreign key (Supplier_ID) references Supplier_table(Supplier_ID));


 Create Table Customer_table(
Customer_ID varchar(25) primary key,
Customer_Name varchar(20),
Industry varchar(20),
Market_Segment varchar(20),
Country varchar(20),
City varchar(20),
Latitude decimal(20,10),
Longitude decimal(20,10));

Create Table sales_orders_table(
Order_ID varchar(25) primary key,
Customer_ID varchar(25),
Product_ID  varchar(25),
Order_Date date,
Order_Status varchar(15),
Order_Quantity int,
Unit_Price decimal(20,10),
Discount decimal(20,10),
Shipping_Mode varchar(20),
Shipping_Carrier varchar(20),
Shipping_Date_Scheduled date,
Shipping_Date_Actual date,
Delivery_Status varchar(20),
Late_Delivery_Risk_Flag int,
VAT_Rate decimal(20,10),
COGS decimal(20,10),
Unit_Price_Effective decimal(20,10),
Order_Total decimal(20,10),
VAT_Amount decimal(20,10),
Profit_Per_Order decimal(20,10),
foreign key (Product_ID) references  product_table(product_ID),
foreign key (Customer_ID) references  Customer_table(Customer_ID));

select * from  product_table;
select * from Supplier_table;
select * from Order_table;
select * from  Customer_table;
select * from sales_orders_table;











