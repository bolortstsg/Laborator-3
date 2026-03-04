drop database if exists join_lab_db;
create database join_lab_db;
use join_lab_db;

create table customers(
customer_id int primary key auto_increment,
name varchar(50),
city varchar(50)
);

create table orders(
order_id int primary key auto_increment,
customer_id int,
order_date date,
foreign key (customer_id) references customers(customer_id)
);

create table products(
product_id int primary key auto_increment,
product_name varchar(50),
price decimal(10, 2)
);

create table order_items(
item_id int primary key auto_increment,
order_id int,
product_id int,
quantity int,
foreign key (order_id) references orders(order_id),
foreign key (product_id) references products(product_id)
);

create table employees(
employee_id int primary key auto_increment,
name varchar(50),
manager_id int,
foreign key(manager_id) references employees(employee_id)
);

insert into customers(name, city) values
('Bat', 'Ulaanbaatar'),
('Sara', 'Darkhan'),
('Bold', 'Ulaanbaatar');

insert into orders (customer_id, order_date) values
(1, '2026-01-01'),
(1, '2026-01-05'),
(2, '2026-02-01');

insert into products(product_name, price) values
('keyboard', 120000),
('mouse', 80000),
('monitor', 600000);

insert into order_items (order_id, product_id, quantity) values
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 1, 1);

insert into employees(name, manager_id) values
('Manager A', NULL),
('Employee B', 1),
('Employee C', 1);

#Inner join
select c.name, o.order_id
from customers c
inner join orders o on c.customer_id=o.customer_id;

#Left join
select c.name, o.order_id
from customers c
left join orders o on c.customer_id=o.customer_id;

#Захиалгагүй үйлчлүүлэгч
SELECT 
    c.name
FROM
    customers c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id
WHERE
    o.order_id IS NULL;
    
#Right join
SELECT 
    c.name, o.order_id
FROM
    customers c
        RIGHT JOIN
    orders o ON c.customer_id = o.customer_id;

#Full join
SELECT 
    c.name, o.order_id
FROM
    customers c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id 
UNION SELECT 
    c.name, o.order_id
FROM
    customers c
        RIGHT JOIN
    orders o ON c.customer_id = o.customer_id;
    
#Self join
SELECT 
    e.name AS employee, m.name AS manager
FROM
    employees e
        LEFT JOIN
    employees m ON e.manager_id = m.employee_id;
    
#Join+Where
SELECT 
    *
FROM
    orders o
        LEFT JOIN
    customers c ON o.customer_id = c.customer_id
WHERE
    c.city = 'Ulaanbaatar';
    
#Олон хүснэгт join
select c.name, p.product_name, oi.quantity 
from customers c
join orders o on c.customer_id=o.customer_id 
join order_items oi on o.order_id = oi.order_id 
join products p on oi.product_id=p.product_id;

#Cross join 
select c.name, p.product_name
from customers c
cross join products p;

#Гэрийн даалгаврын туршилт
#Union, Union all, Cross join ялгааг туршиж харуулах.
#Union
SELECT 
    name
FROM
    customers 
UNION SELECT 
   customer_id
FROM
    orders
;
#Union All
SELECT 
    name
FROM
    customers 
UNION ALL SELECT 
    customer_id
FROM
    orders;

#Cross join
SELECT 
    c.name, o.order_date
FROM
    customers c
        CROSS JOIN
    orders o;
    
#Self join дээрх ON нөхцөлийн талбарын байрыг солиход үр дүн өөрчлөгдөж байгаа эсэх.
SELECT 
    e.name AS employee, m.name AS manager
FROM
    employees e
        LEFT JOIN
    employees m ON e.employee_id = m.manager_id;
    
# customers, orders, order_items хүснэгтүүдийн харьцааг жишээгээр тайлбарлах.
select c.name, p.product_name, oi.quantity 
from customers c
join orders o on c.customer_id=o.customer_id 
join order_items oi on o.order_id = oi.order_id 
join products p on oi.product_id=p.product_id;