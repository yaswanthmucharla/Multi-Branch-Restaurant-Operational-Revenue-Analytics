USE foodunity_restaurant;
START transaction;

# Check whether all required tables are successfully imported into the database
# Table_1
select * from branches_master;
#Table_2
select * from menu_master;
#Table_3
select * from calendar_master;
#Table_4
select * from customers ;
#Table_5
select * from order_details;
#Table_6
select * from orders_header;
#Table_7
select * from food_wastage;