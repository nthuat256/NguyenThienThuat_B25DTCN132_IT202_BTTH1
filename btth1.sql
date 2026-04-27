drop database mini_mart;
create database mini_mart;
use mini_mart;

create table customers (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    phone varchar(15) unique,
    address varchar(255),
    customer_type tinyint default 0
);

create table products (
    id int auto_increment primary key,
    product_name varchar(150) not null,
    category varchar(100) not null,
    price decimal(10,2) check (price >= 0),
    stock int default 0 check (stock >= 0)
);

create table orders (
    id int auto_increment primary key,
    customer_id int not null,
    order_date datetime default current_timestamp,
    status tinyint default 1,
    foreign key (customer_id) references customers(id)
);

create table order_details (
    id int auto_increment primary key,
    order_id int not null, 
    product_id int not null,
    quantity int check (quantity > 0),
    total_price decimal(10,2),
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);
insert into customers (full_name, phone, address, customer_type) values
('nguyen van a', '090000001', 'ha noi', 1),
('tran thi b', '090000002', 'ha noi', 0),
('le van c', '090000003', 'hai phong',1),
('pham thi d', '090000004', 'da nang',0),
('hoang van e', '090000005', 'hcm',0),
('do thi f', '090000006', 'hue',0),
('bui van g', '090000007', 'can tho',0);

insert into products (product_name, category, price, stock) values
('sua tuoi', 'thuc pham', 20000, 50),
('banh mi', 'thuc pham', 10000, 100),
('nuoc ngot', 'do uong', 15000, 80),
('cafe', 'do uong', 30000, 40),
('mi goi', 'thuc pham', 5000, 200),
('xa phong', 'gia dung', 25000, 60),
('dau goi', 'gia dung', 70000, 30),
('kem danh rang', 'gia dung', 30000, 0),
('tra sua', 'do uong', 35000, 25),
('snack', 'thuc pham', 12000, 90);

insert into orders (customer_id, order_date, status) values
(1,'2024-01-15',1),
(2,'2024-02-20',1),
(3,'2024-03-05',0),
(4,'2024-04-10',1),
(7,'2024-05-01',1);

insert into order_details (order_id, product_id, quantity, total_price) values
(1, 1, 2, 40000),
(1, 2, 3, 30000),
(1, 3, 1, 15000),
(2, 4, 1, 30000),
(2, 5, 5, 25000),
(3, 6, 2, 50000),
(3, 7, 1, 70000),
(4, 8, 1, 30000),
(4, 9, 2, 70000),
(4, 10, 3, 36000),
(5, 1, 1, 20000),
(5, 3, 2, 30000);

update products
set stock = stock - 5
where id = 1;