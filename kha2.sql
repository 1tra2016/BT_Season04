-- create database season4;

create schema bt_kha_2;
set search_path to bt_kha_2;

create table products (
    id serial primary key,
    name varchar(50),
    category varchar(50),
    price decimal(10,2),
    stock int
);

insert into products (name, category, price, stock) values
('Laptop Dell', 'Electronics', 1500.00, 5),
('Chuột Logitech', 'Electronics', 25.50, 50),
('Bàn phím Razer', 'Electronics', 120.00, 20),
('Tủ lạnh LG', 'Home Appliances', 800.00, 3),
('Máy giặt Samsung', 'Home Appliances', 600.00, 2);

insert into products(name,category,price,stock) values ('Điều hòa Panasonic','Home Appliances',400.00,10);
update products set stock = 7 where products.name = 'Laptop Dell';
delete from products where stock = 0;
select p.name,p.category,p.price,p.stock from products p order by price;
select distinct(p.category) from products p;
select p.name,p.category,p.price,p.stock from products p where price between 100.00 and 1000.00;
select p.name,p.category,p.price,p.stock from products p where (p.name ilike '%LG%' or p.name ilike '%Samsung%');
select p.name,p.category,p.price,p.stock from products p order by price desc limit(2) offset(1);



