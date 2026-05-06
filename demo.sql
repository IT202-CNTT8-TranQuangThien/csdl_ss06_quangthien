create database ss06_cntt8;
use ss06_cntt8;

create table categories (
	cat_id varchar(10) primary key,
    cat_name varchar(255) not null unique,
    cat_status bit default 0 -- bit chỉ lưu 2 giá trị 0 và 1
);

create table products(
	pro_id varchar(10) primary key ,
    pro_name varchar(255) not null,
    pro_price decimal(15, 2) not null check(pro_price >= 0),
    quantity int not null check(quantity >= 0),
    pro_date datetime default current_timestamp,
    cat_id varchar(10),
    constraint foreign key (cat_id) references categories(cat_id)
);

INSERT INTO categories
VALUES('cat001', 'Quan Ao', 1),
('cat002', 'Dien tu', 1),
('cat003', 'Gia dung', 1),
('cat004', 'Noi that', 0),
('cat005', 'Thuc pham', default);

INSERT INTO products
VALUES('p001', 'Ao so mi', 2000, 15, default, 'cat001'),
('p002', 'Ao thun', 3000, 17, default, 'cat001'),
('p003', 'Laptop', 10000, 5, default, 'cat002'),
('p004', 'Ao so mi', 7000, 15, default, 'cat001'),
('p005', 'Tu lanh', 4000, 19, default, 'cat003');

-- JOIN MYSQL -- W3S
-- Tìm những danh muc có sản phẩm (cat001, cat002, cat003)
--  INNER JOIN 
SELECT c.cate_name as 'Ten danh muc', p.pro_name as 'Ten san pham'
FROM categories as c
INNER JOIN products as p
ON c.cate_id = p.cate_id;
-- LEFT JOIN
SELECT c.cate_name as 'Ten danh muc', p.pro_name as 'Ten san pham'
FROM categories as c
LEFT JOIN products as p
ON c.cate_id = p.cate_id;
-- RIGHT JOIN
SELECT c.cate_name as 'Ten danh muc', p.pro_name as 'Ten san pham'
FROM categories as c
RIGHT JOIN products as p
ON c.cate_id = p.cate_id;
-- GROUP BY -- Trong select có những côt nào, thì trong group by phải có cột đó
-- hoặc phải nằm trong hàm tổng hợp
SELECT pro_name, pro_quantity, MAX(pro_price) -- Sai
FROM products;
-- Lấy ra tên sản phẩm và số lượng từng sản phẩm
SELECT pro_name, COUNT(pro_id)
FROM products
GROUP BY pro_name;
-- Lấy ra tên danh mục và số lượng sản phẩm của từng danh mục (Tên danh mục, Số lượng SP)
select c.cat_name, count(pro_id)
from categories as c
inner join products as p
on c.cat_id = p.cat_id
group by c.cat_name;
-- lấy ra nhóm số lượng bé hơn 2
select c.cat_name, count(pro_id)
from categories as c
inner join products as p
on c.cat_id = p.cat_id
group by c.cat_name
having count(pro_id) < 2;
-- lấy ra nhóm có số lượng sp lớn nhất
select c.cat_name, count(pro_id)
from categories as c
inner join products as p
on c.cat_id = p.cat_id
group by c.cat_name
having count(p.pro_id) >= all (
	select count(pro_id)
    from products
    group by cat_id
);
-- LẤY RA NHÓM CÓ SỐ LƯỢNG SP NHỎ NHẤT
select c.cat_name, count(pro_id)
from categories as c
inner join products as p
on c.cat_id = p.cat_id
group by c.cat_name
having count(pro_id) <= all (
	select count(pro_id)
    from products
    group by cat_id
);
-- LẤY RA NHÓM CÓ SL SP TRUNG BÌNH
SELECT c.cat_name, COUNT(p.pro_id)
FROM categories AS c
INNER JOIN products AS p ON c.cat_id = p.cat_id
GROUP BY c.cat_name
having count(p.pro)
-- HAVING COUNT(p.pro_id) >= (SELECT COUNT(*) FROM products) / 5;

