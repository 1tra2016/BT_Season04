-- create database season4;

create schema bt_gioi_2;
set search_path to bt_gioi_2;

create table customers (
    id serial primary key,
    name varchar(50),
    city varchar(50)
);

create table orders (
    id serial primary key,
    customer_id int references customers(id),
    product varchar(50),
    quantity int,
    price decimal(10,2),
    order_date date
);

insert into customers (name, city) values
	('An', 'Hà Nội'),
	('Bình', 'HCM'),
	('Cường', 'Đà Nẵng'),
	('Dương', 'Hà Nội');

insert into orders (customer_id, product, quantity, price, order_date) values
	(1, 'Laptop', 2, 1500.00, '2025-10-01'),
	(2, 'Chuột', 5, 25.50, '2025-10-02'),
	(3, 'Bàn phím', 3, 120.00, '2025-10-03'),
	(1, 'Laptop', 1, 1500.00, '2025-10-05'),
	(4, 'Tủ lạnh', 1, 800.00, '2025-10-06');

insert into orders (customer_id, product, quantity, price, order_date) 
	values ((select customers.id from customers where customers.name like 'Bình'),'Laptop',1,1500.00,'2025-10-10');

update orders set quantity = 3 where orders.product like 'Laptop' and order_date = '2025-10-01' and orders.customer_id = (select customers.id from customers where customers.name like 'An');
delete from orders where quantity = 0;

select c.name, o.product, (price*quantity) as tong_tien 
	from orders o full outer join customers c on o.customer_id = c.id
	order by tong_tien desc;

select c.name, sum(o.price*o.quantity) as tong_tien
	from customers c full outer join orders o on c.id=o.customer_id
	group by c.name, o.customer_id
	having sum(o.price*o.quantity) >2000;

select c.name, c.city, o.product
	from customers c full outer join orders o on c.id=o.customer_id
	where o.product like 'Laptop';

select c.name, sum(o.price*o.quantity) as tong_tien
	from customers c full outer join orders o on c.id=o.customer_id
	group by c.name, o.customer_id
	order by tong_tien desc limit(3);