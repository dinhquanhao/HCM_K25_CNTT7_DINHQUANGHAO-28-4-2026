create database salesmanagement;
use salesmanagement;

create table product (
    product_id varchar(10) primary key,
    product_name varchar(100),
    nha_san_xuat varchar(100),
    price decimal(12,2),
    stock int
);

create table customer (
    customer_id varchar(10) primary key,
    name varchar(100),
    email varchar(100),
    phone varchar(20),
    address varchar(200)
);

create table orders (
    order_id varchar(10) primary key,
    order_date date,
    total_amount decimal(12,2),
    customer_id varchar(10),
    foreign key (customer_id) references customer(customer_id)
);

create table order_detail (
    order_id varchar(10),
    product_id varchar(10),
    quantity int,
    price_at_time decimal(12,2),
    primary key (order_id, product_id),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references product(product_id)
);

alter table orders
add note text;

alter table product
change nha_san_xuat nhasanxuat varchar(100);

drop table order_detail;
drop table orders;

insert into product values
('p01','macbook air m2','apple',18000000,10),
('p02','iphone 14','apple',15000000,20),
('p03','dell xps 13','dell',17000000,15),
('p04','asus rog','asus',20000000,5),
('p05','logitech mouse','logitech',500000,50);

insert into customer values
('c01','nguyen van a','a@gmail.com','0123','hcm'),
('c02','tran van b','b@gmail.com',null,'hn'),
('c03','le van c','c@gmail.com','0456','dn'),
('c04','pham van d','d@gmail.com','0789','hcm'),
('c05','hoang van e','e@gmail.com',null,'hn');

insert into orders values
('dh001','2024-01-01',30000000,'c01'),
('dh002','2024-01-02',15000000,'c03'),
('dh003','2024-01-03',20000000,'c04'),
('dh004','2024-01-04',500000,'c01'),
('dh005','2024-01-05',17000000,'c03');

insert into order_detail values
('dh001','p01',1,18000000),
('dh001','p02',1,12000000),
('dh002','p02',1,15000000),
('dh003','p04',1,20000000),
('dh004','p05',1,500000);

update product
set price = price * 1.1
where nhasanxuat = 'apple';

delete from customer
where phone is null;

select *
from product
where price between 10000000 and 20000000;

select p.product_name
from product p
join order_detail od on p.product_id = od.product_id
where od.order_id = 'dh001';

select distinct c.*
from customer c
join orders o on c.customer_id = o.customer_id
join order_detail od on o.order_id = od.order_id
join product p on od.product_id = p.product_id
where p.product_name = 'macbook air m2';