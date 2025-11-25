-- PHẦN 2: Thiết kế cơ sở dữ liệu
-- 1. Thiết kế cơ sở dữ liệu theo ERD về quản lý các khoá học online.
create database course_management;
use course_management;
-- Tạo bảng course
create table course(
course_id varchar(10) not null primary key,
course_name varchar(100) not null,
category varchar(100),
start_date date,
end_date date,
fee decimal(10,2) not null
);
-- Tạo bảng student
create table student(
student_id varchar(10) not null primary key,
student_full_name varchar(150) not null,
student_email varchar(255) not null unique,
student_phone varchar(15) not null unique,
student_dob date not null
);
-- Tạo bảng Enrollment
create table Enrollment(
enrollment_id int auto_increment not null primary key,
student_id varchar(10) not null,
foreign key (student_id) references student(student_id),
course_id varchar(10) not null,
foreign key (course_id) references course(course_id),
enroll_date date not null,
enrollment_status enum('Confirmed','Cancelled','Pending')
);
-- Tạo bảng Payment
create table Payment(
payment_id int auto_increment primary key,
enrollment_id int not null,
foreign key (enrollment_id) references Enrollment(enrollment_id),
payment_method enum('Credit Card','Bank Transfer','Cash') not null,
payment_amount decimal(10,2),
payment_date date ,
payment_status enum('Success','Failed','Pending')
);
-- 2. Thêm cột gender có kiểu dữ liệu là enum với các giá trị 'Nam', 'Nữ', 'Khác' trong bảng student.
ALTER TABLE Student
ADD gender ENUM('Nam', 'Nữ', 'Khác');
-- 3. Thêm cột slot_count trong bảng Enrollment có kiểu dữ liệu là integer, có rằng buộc NOT NULL và giá trị mặc định là 1. Cột này thể hiện số lượng chỗ đã đặt trong khoá học online đăng ký
alter table Enrollment
add slot_count int not null default 1;
-- 4. Thêm rằng buộc cho cột payment_amount trong bảng Payment phải có giá trị lớn hơn 0 và có kiểu dữ liệu là DECIMAL(10, 2).
ALTER TABLE Payment
MODIFY payment_amount DECIMAL(10,2);
ALTER TABLE Payment
ADD CONSTRAINT chk_payment_amount CHECK (payment_amount > 0);

-- PHẦN 3: Thao tác với dữ liệu các bảng
-- 1. Thêm bảng
INSERT INTO Student (student_id, student_full_name, student_email, student_phone, student_dob, gender)
VALUES
('S0001', 'Le Hoang Nam', 'nam.le@example.com', '0901001001', '1995-01-01', 'Nam'),
('S0002', 'Nguyen Minh Chau', 'chau.nguyen@example.com', '0902002002', '1996-02-02', 'Nữ'),
('S0003', 'Pham Bao Anh', 'bao.pham@example.com', '0903003003', '1997-03-03', 'Nam'),
('S0004', 'Tran Kim Lien', 'lien.tran@example.com', '0904004004', '1998-04-04', 'Nữ'),
('S0005', 'Hoang Tien Dat', 'dat.hoang@example.com', '0905005005', '1999-05-05', 'Nam'),
('S0006', 'Vo Thi Mai', 'mai.vo@example.com', '0906006006', '2000-06-06', 'Nữ'),
('S0007', 'Doan Minh Tri', 'tri.doan@example.com', '0907007007', '2001-07-07', 'Nam'),
('S0008', 'Nguyen Thanh Ha', 'ha.nguyen@example.com', '0908008008', '2002-08-08', 'Nữ'),
('S0009', 'Trinh Bao Vy', 'vy.trinh@example.com', '0909009009', '2003-09-09', 'Nữ'),
('S0010', 'Bui Hoang Nam', 'nam.bui@example.com', '0910001010', '2004-10-10', 'Nam');

insert into course(course_id,course_name,category,start_date,end_date,fee)
values 
('C001','Web Development','Programming','2025-07-01','2025-08-01','120.0'),
('C002','Data Analysis','Data Science','2025-07-10','2025-08-15','150.0'),
('C003','Basic Photoshop','Design','2025-07-05','2025-07-30','90.0'),
('C004','Intro to Marketing','Marketing','2025-07-12','2025-08-20','110.0');

INSERT INTO Enrollment (enrollment_id, student_id, course_id, enroll_date, enrollment_status, slot_count) VALUES
(1, 'S0001', 'C001', '2025-06-01', 'Confirmed', 1),
(2, 'S0002', 'C002', '2025-06-02', 'Pending', 2),
(3, 'S0003', 'C003', '2025-06-03', 'Cancelled', 3),
(4, 'S0004', 'C004', '2025-06-04', 'Confirmed', 1),
(5, 'S0005', 'C001', '2025-06-05', 'Pending', 2),
(6, 'S0006', 'C002', '2025-06-06', 'Cancelled', 3),
(7, 'S0007', 'C003', '2025-06-07', 'Confirmed', 1),
(8, 'S0008', 'C004', '2025-06-08', 'Pending', 2),
(9, 'S0009', 'C001', '2025-06-09', 'Cancelled', 3),
(10, 'S0010', 'C002', '2025-06-10', 'Confirmed', 1),
(11, 'S0001', 'C003', '2025-06-11', 'Pending', 2),
(12, 'S0002', 'C004', '2025-06-12', 'Cancelled', 3),
(13, 'S0003', 'C001', '2025-06-13', 'Confirmed', 1),
(14, 'S0004', 'C002', '2025-06-14', 'Pending', 2),
(15, 'S0005', 'C003', '2025-06-15', 'Cancelled', 3),
(16, 'S0006', 'C004', '2025-06-16', 'Confirmed', 1),
(17, 'S0007', 'C001', '2025-06-17', 'Pending', 2),
(18, 'S0008', 'C002', '2025-06-18', 'Cancelled', 3),
(19, 'S0009', 'C003', '2025-06-19', 'Confirmed', 1),
(20, 'S0010', 'C004', '2025-06-20', 'Pending', 2);

INSERT INTO Payment (payment_id, enrollment_id, payment_method, payment_amount, payment_date, payment_status)
VALUES
(1, 1, 'Credit Card', 120.0, '2025-06-01', 'Success'),
(2, 2, 'Bank Transfer', 150.0, '2025-06-02', 'Failed'),
(3, 3, 'Cash', 90.0, '2025-06-03', 'Pending'),
(4, 4, 'Credit Card', 110.0, '2025-06-04', 'Success'),
(5, 5, 'Cash', 120.0, '2025-06-05', 'Pending'),
(6, 6, 'Cash', 150.0, '2025-06-06', 'Success'),
(7, 7, 'Credit Card', 90.0, '2025-06-07', 'Failed'),
(8, 8, 'Bank Transfer', 110.0, '2025-06-08', 'Pending'),
(9, 9, 'Cash', 120.0, '2025-06-09', 'Success'),
(10, 10, 'Credit Card', 150.0, '2025-06-10', 'Pending');

-- 2. Viết câu UPDATE cho phép cập nhật trạng thái thanh toán trong bảng Payment:
-- Cập nhật trạng thái thanh toán thành "Success" nếu số tiền thanh toán (payment_amount) > 0 và phương thức thanh toán là "Credit Card".
set sql_safe_updates = 0;
update payment
set payment_status = 'Success' where payment_amount > 0 
and payment_method = 'Credit Card';
-- Cập nhật trạng thái thanh toán thành "Pending" nếu phương thức thanh toán là "Bank Transfer" và số tiền thanh toán nhỏ hơn 100.
update payment
set payment_status = 'Pending' where payment_method = 'Bank Transfer' and payment_amount < 100;
-- Chỉ cập nhật trạng thái thanh toán cho những giao dịch có ngày thanh toán (payment_date) là trước ngày hiện tại (CURRENT_DATE)
UPDATE Payment
SET payment_status = 'Success'
WHERE payment_amount > 0
  AND payment_method = 'Credit Card'
  AND payment_date < CURRENT_DATE;
-- 3. Xóa các bản ghi trong bảng Payment nếu trạng thái thanh toán là "Pending" và phương thức thanh toán là "Cash".
delete from Payment 
where payment_status = 'Pending' and payment_method = 'Cash';

-- PHẦN 4: Truy vấn dữ liệu
-- 1. Lấy 5 học viên gồm mã, tên, email, ngày sinh, giới tính, sắp xếp theo tên tăng dần.
select student_id, student_full_name, student_email,student_dob,gender
from student
order by student_full_name ASC
limit 5;
-- 2. Lấy thông tin các khóa học gồm mã, tên, danh mục, sắp xếp theo học phí giảm dần.
select course_id, course_name,category, fee
from course 
order by fee DESC;
-- 3. Lấy thông tin các học viên gồm mã học viên, tên học viên, khoá học đã đăng ký và trạng thái Enrollment là "Cancelled"
select s.student_id,s.student_full_name,e.course_id,e.enrollment_status
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
WHERE e.enrollment_status = 'Cancelled';
-- 4. Danh sách các khoá học với slot_count cho các khoá “Confirmed”, sắp xếp giảm dần theo slot_count
SELECT e.course_id, e.student_id, c.course_name, e.slot_count
FROM Enrollment e
JOIN Course c ON e.course_id = c.course_id
WHERE e.enrollment_status = 'Confirmed'
ORDER BY e.slot_count DESC;
-- 5. Danh sách học viên có slot_count từ 2 đến 3, sắp xếp theo tên học viên
SELECT e.course_id, s.student_full_name, c.course_name, e.slot_count
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id
WHERE e.slot_count BETWEEN 2 AND 3
ORDER BY s.student_full_name ASC;
-- 6. Học viên có ít nhất 2 slot và thanh toán trạng thái ‘Pending’
SELECT DISTINCT s.student_id, s.student_full_name, e.slot_count, p.payment_status
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Payment p ON e.enrollment_id = p.enrollment_id
WHERE e.slot_count >= 2 AND p.payment_status = 'Pending';
-- 7. Học viên và số tiền đã thanh toán với trạng thái ‘Success’
SELECT s.student_id, s.student_full_name, p.payment_amount
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Payment p ON e.enrollment_id = p.enrollment_id
WHERE p.payment_status = 'Success';
-- 8. 5 học viên đầu tiên có slot_count > 1, sắp xếp giảm dần theo slot_count
SELECT s.student_id, s.student_full_name, e.slot_count, e.enrollment_status
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
WHERE e.slot_count > 1
ORDER BY e.slot_count DESC
LIMIT 5;
-- 9. Khoá học có số lượng đăng ký nhiều nhấtSELECT e.course_id, c.course_name, COUNT(*) AS total_enrollments
SELECT e.course_id, c.course_name, COUNT(*) AS total_enrollments
FROM Enrollment e
JOIN Course c ON e.course_id = c.course_id
GROUP BY e.course_id
ORDER BY total_enrollments DESC
LIMIT 1;
-- 10. Học viên có ngày sinh trước năm 2000 và đã thanh toán thành công
SELECT DISTINCT s.student_id, s.student_full_name, s.student_dob, p.payment_status
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Payment p ON e.enrollment_id = p.enrollment_id
WHERE s.student_dob < '2000-01-01' AND p.payment_status = 'Success';
