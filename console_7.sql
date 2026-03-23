create database LibraryDB;
create schema sales;
create table sales.products (
    product_id serial primary key ,
    product_name varchar(30) not null,
    price numeric(10,2) check ( price >8  ),
    stock_quantity int
);
CREATE SCHEMA library;

CREATE TABLE library.members (
     member_id SERIAL PRIMARY KEY
);
create table sales.orders (
    order_id serial primary key ,
    order_date date default current_date,
    member_id int references Library.members(member_id)
);
create table sales.orderdetail (
   order_detail_id serial primary key ,
    orer_id int references sales.orders(order_id),
    product_id int references sales.products(product_id),
    quantity int not null
);
DROP TABLE sales.orderdetail;