create database ss10b3;
use ss10b3;

-- view dùng để tổng hợp dữ liệu từ nhiều bảng, che giấu dữ liệu chi tiết
-- view có group by, sum, count thường không cho phép update (đảm bảo tính toàn vẹn báo cáo)
-- tạo bảng departments
create table departments (
    dept_id int primary key,
    dept_name varchar(100)
);

-- tạo bảng patients (liên kết patient_id)
create table patients (
    patient_id int primary key,
    full_name varchar(100)
);

-- tạo bảng invoices (kết nối bệnh nhân và khoa, chứa doanh thu)
create table invoices (
    invoice_id int primary key,
    patient_id int,
    dept_id int,
    amount decimal(10,2)
);

-- chèn dữ liệu mẫu
insert into departments values (1, 'nội'), (2, 'ngoại');
insert into patients values (1, 'a'), (2, 'b'), (3, 'c');
insert into invoices values 
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);

-- tạo view báo cáo
-- count distinct đếm số bệnh nhân, sum tính tổng doanh thu
create view department_revenue_view as
select 
    d.dept_name,
    count(distinct i.patient_id) as total_patients,
    sum(i.amount) as total_revenue
from departments d
join invoices i on d.dept_id = i.dept_id
group by d.dept_name;

-- kiểm tra dữ liệu báo cáo
select * from department_revenue_view;

-- thử update (sẽ bị từ chối vì view có group by + hàm tổng hợp)
update department_revenue_view
set total_revenue = 9999
where dept_name = 'nội';

-- kết luận
-- view giúp tổng hợp dữ liệu và che giấu chi tiết bệnh nhân
-- không thể update trực tiếp → đảm bảo tính minh bạch và toàn vẹn dữ liệu