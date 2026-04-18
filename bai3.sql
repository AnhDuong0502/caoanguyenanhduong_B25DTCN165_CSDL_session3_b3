create database customers_management;
use customers_management;
create table customers (
    customerid int primary key auto_increment,
    fullname varchar(100),
    email varchar(100),
    city varchar(50),
    lastpurchasedate date, 
    status varchar(20), 
    gender varchar(10),
    dateofbirth date,
    points int,
    address varchar(255)
) engine=innodb default charset=utf8mb4;


insert into customers (fullname, email, city, lastpurchasedate, status) values
('nguyen van a', 'anv@gmail.com', 'ha noi', '2025-05-20', 'active'), 
('tran thi b', 'btt@gmail.com', 'ha noi', '2026-02-10', 'active'), 
('le van c', null, 'ha noi', '2025-01-15', 'active'), 
('pham minh d', 'dpm@gmail.com', 'ha noi', '2024-12-01', 'locked'), 
('hoang an e', 'eha@gmail.com', 'tp hcm', '2025-03-01', 'active'); 

select 
    fullname,
    email
from customers
where city = 'ha noi'
and lastpurchasedate < '2025-10-01'
and email is not null
and status = 'active';
-- giải pháp là dùng lệnh where lọc ra sản khách hàng đến từ Hà Nội, có ngày mua hàng cuối trước ngày 01/10/2025
-- đồng thời chỉ lấy những khách có email và tài khoản đang hoạt động. Kết quả trả về gồm họ tên và email để phục vụ hệ thống gửi mail marketing.