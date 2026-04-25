create database mini_mart;
use mini_mart;
create table customers(
	customer_id int primary key auto_increment,
    full_name varchar(50) not null,
    phone varchar(50) not null unique,
    address varchar(200) not null,
    customer_type varchar(20) default 'Normal' check (customer_type in ('normal', 'VIP') )
);

create table products (
	product_id int primary key auto_increment,
    product_name varchar(50) not null,
    category varchar(50) not null,
    price decimal(10,2) check (price>0),
    stock int check(stock>=0) default 1
);

create table orders (
	order_id int primary key auto_increment,
    customer_id int not null,
    order_date datetime default current_timestamp,
    `status` varchar(20) default 'completed' check ( `status` in ('completed', 'cancelled')),
    foreign key (customer_id) references customers (customer_id)
);

create table order_details (
	order_detail_id int primary key auto_increment,
    order_id int not null,
    product_id int not null,
    quantity int check (quantity>0) not null,
    total_price decimal(10,2) check (total_price >0),
    foreign key (order_id) references orders (order_id),
    foreign key (product_id) references products (product_id)
);

insert into customers (full_name, phone, address, customer_type) 
values ('Nguyen Van A', '0987564732', 'Ha Noi', 'VIP'),
('Tran Thi B', '0238746593', 'Hai Duong', 'VIP'),
('Le Van C', '0956437829', 'Da Nang', 'Normal'),
('Pham Minh D', '0936472678', 'Hai Phong', 'Normal'),
('Hoang An E', '0906785328', 'Can Tho', 'Normal'),
('Vu Binh F', '0356826058', 'Ha Noi', 'Normal'), 
('Ha Van G', '0387474507', 'HCM', 'VIP');   

insert into products (product_name, category, price, stock) 
values ('Matcha', 'Thuc pham', 15000, 50),    
('Banh mi', 'Thuc pham', 10000, 20),      
('Trung ga', 'Thuc pham', 30000, 0),      
('Chao chong dinh', 'Gia dung', 250000, 15),
('Noi com dien', 'Gia dung', 800000, 10),
('Am sieu toc', 'Gia dung', 300000, 8),
('Chuot khong day', 'Dien tu', 150000, 25),
('iphone', 'Dien tu', 15000000, 12),
('Tai nghe', 'Dien tu', 500000, 7),
('Pin du phong', 'Dien tu', 350000, 14);

insert into orders (customer_id, order_date, `status`) 
values (1, '2026-04-20 08:30:00', 'completed'), 
(2, '2026-04-21 09:15:00', 'completed'),
(3, '2026-04-22 10:00:00', 'cancelled'), 
(4, '2026-04-23 14:45:00', 'completed'), 
(5, '2026-04-24 16:20:00', 'cancelled'); 

insert into order_details (order_id, product_id, quantity, total_price) 
values (1, 1, 2, 30000), (1, 2, 1, 10000), 
(1, 7, 1, 150000), (2, 4, 1, 250000), 
(2, 5, 1, 800000), (3, 8, 1, 1500000), 
(3, 9, 1, 500000), (4, 1, 5, 75000), 
(4, 10, 1, 350000), (5, 2, 3, 30000), 
(5, 4, 1, 250000), (5, 6, 1, 300000); 

update products set stock = stock - 5 where product_id = 1;
SELECT product_id, product_name, stock FROM products WHERE product_id = 1;