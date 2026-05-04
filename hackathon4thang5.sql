create database hackathon_two;
use hackathon_two;
-- I tạo bảng 
create table Books(
book_id VARCHAR(5) primary key not null,
title VARCHAR(150) not null unique,
author VARCHAR(100) not null,
category VARCHAR(50) not null, 
-- thêm ràng buộc lớn hơn 0  
price DECIMAL(10,2) not null check (price > 0), 
-- thiết lập giá trị mặc định cho cột status trong bảng Books là 'Available'. 
status VARCHAR(20) not null default('Available')
);
create table Members (
member_id  VARCHAR(5) primary key not null,
full_name VARCHAR(100) not null,
email VARCHAR(100) not null unique,
phone VARCHAR(15) not null,
membership_type VARCHAR(50) not null
);
create table Loans(
loan_id int primary key auto_increment not null,
book_id VARCHAR(5) not null,
member_id VARCHAR(5) not null,
loan_date date not null,
return_date date ,
foreign key (book_id) references Books(book_id),
foreign key ( member_id) references Members(member_id)
);
create table  Fines (
fine_id int auto_increment primary key not null,
loan_id int not null,
fine_amount DECIMAL(10,2) not null,
fine_reason VARCHAR(255) not null,
foreign key (loan_id) references Loans(loan_id)
);
-- Thêm cột published_year (INT) vào bảng Books. 
alter table Books add published_year int;
-- phần II chèn dữ liệu 
insert into Books value
('B01', 'Đất rừng phương Nam', 'Đoàn Giỏi', 'Tiểu thuyết', 120000.00, 'Available', 2020),
('B02', 'Lập trình Python', 'Nguyễn Anh', 'Công nghệ', 250000.00, 'Borrowed', 2022),
('B03', 'Kỹ thuật lập trình C', 'Lê Nam', 'Công nghệ', 180000.00, 'Available', 2021),
('B04', 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 85000.00, 'Borrowed', 2019),
('B05', 'Tư duy logic', 'Phạm Minh', 'Kỹ năng', 150000.00, 'Available', 2023);
insert into Members value
('M01', 'Trần Văn An', 'an.tv@gmail.com', '0912345678', 'Student'),
('M02', 'Nguyễn Thị Bình', 'binh.nt@gmail.com', '0987654321', 'Teacher'),
('M03', 'Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', '0911223344', 'Student'),
('M04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0922334455', 'Guest'),
('M05', 'Lê Hồng Anh', 'anh.lh@gmail.com', '0933445566', 'Student');
insert into Loans value 
(1, 'B02', 'M01', '2025-11-10', '2025-11-20'),
(2, 'B04', 'M03', '2025-11-12', NULL),
(3, 'B01', 'M02', '2025-11-15', '2025-11-25'),
(4, 'B02', 'M05', '2025-12-01', NULL),
(5, 'B03', 'M01', '2025-12-05', '2025-12-15'),
(6, 'B05', 'M03', '2025-12-10', NULL);
insert into Fines value 
(1, 1, 15000.00, 'Quá hạn 5 ngày'),
(2, 3, 5000.00, 'Làm rách trang sách'),
(3, 5, 20000.00, 'Quá hạn 7 ngày');

-- cập nhật sửa xoá 
-- 1 Cập nhật membership_type của độc giả 'M01' thành 'Teacher'
update Members set membership_type = 'Teacher' where member_id = 'M01';
-- 2 Tăng giá sách (price) thêm 5% cho các sách thuộc thể loại 'Công nghệ'.
update Books set price = price + price * 0.05 where category = 'Công nghệ';
-- 3 Xóa các khoản phạt (Fines) có số tiền (fine_amount) nhỏ hơn 10,000.
delete from Fines where fine_amount < 10000;
-- 4 Cập nhật status của tất cả các cuốn sách có năm xuất bản (published_year) trước năm 2020 thành 'Lost'. 
update Books set status = 'Lost' where published_year < 2020;
-- 5 Cập nhật return_date thành ngày hiện tại cho tất cả các đơn mượn (Loans) của độc giả có mã 'M01' mà chưa trả sách (đang có return_date là NULL) 
update Loans set return_date = loan_date where member_id = 'M01' and return_date is null;
-- III truy vấn dữ liệu 
-- 1 Liệt kê tất cả sách có giá từ 100,000 đến 500,000. 
select * from Books where price between 100000 and 500000;
-- 2. Lấy thông tin full_name, email của độc giả có họ 'Nguyễn'.
select full_name, email from Members where full_name like('Nguyễn%%');
-- 3. Hiển thị danh sách sách gồm title, author, sắp xếp theo price giảm dần.
select title, author from Books order by price desc;
-- 4. Lấy ra 3 cuốn sách mới nhất (dựa trên published_year).
select * from Books order by published_year desc limit 3;
-- 5. Hiển thị thông tin mượn sách (Loans) diễn ra trong tháng 11/2025.
 select * from Loans where loan_date between '2025-11-1' and '2025-11-30';
-- 6 Hiển thị danh sách các cuốn sách có tên (title) bắt đầu bằng chữ 'L' hoặc kết thúc bằng chữ 'n' 
select * from Books where title like ('L%%') or title like ('%%n');
-- 7 Lấy thông tin các đơn mượn sách có ngày mượn (loan_date) nằm trong khoảng từ '2025-11-01' đến '2025-12-15'  
 select * from Loans where loan_date between '2025-11-01' and '2025-12-15';
-- 8 Hiển thị danh sách độc giả gồm member_id, full_name, phone và sắp xếp theo tên độc giả (full_name) theo bảng chữ cái (A-Z) 
 select member_id, full_name, phone from Members order by full_name asc;
-- III truy vấn dữ liệu (nâng cao)
-- 1 Hiển thị loan_id, full_name (độc giả), title (sách), loan_date của các độc giả loại 'Student'.
select l.loan_id, m.full_name, b.title, l.loan_date
from Members m
join Loans l on m.member_id = l.member_id
join Books b on l.book_id = b.book_id
where membership_type = 'Student';
-- 2 Thống kê mỗi thể loại (category) có bao nhiêu cuốn sách. 
select category, count(category) countbooks 
from Books 
group by category;
-- 3  Liệt kê danh sách độc giả và tổng số lần họ đã mượn sách. Hiển thị cả người chưa mượn lần nào.
select m.member_id, m.full_name, count(m.member_id) countloans
from Members m
left join Loans l on l.member_id = m.member_id
group by m.member_id;
-- 4 Tìm các cuốn sách chưa từng được ai mượn.
select * 
from Books b 
join Loans l on l.book_id = b.book_id
where status not in ('Borrowed');
-- 5 Tính tổng số tiền phạt mà mỗi độc giả phải trả (Hiển thị: full_name, total_fine)
select m.full_name, sum(fine_amount) total_fine
from Members m
join Loans l on l.member_id = m.member_id
join Fines f on l.loan_id = f.loan_id
group by m.member_id
order by total_fine desc;
-- 6 Hiển thị tên các độc giả đã mượn trên 2 cuốn sách khác nhau
 -- 7 Tìm độc giả đã mượn cuốn sách có giá cao nhất trong thư viện (Hiển thị: full_name, title, price).
select full_name, title, price
from Members m 
join Loans l on m.member_id = l.member_id
join Books b on l.book_id = b.book_id
order by price desc
limit 1;
-- 8 Liệt kê thông tin các cuốn sách thuộc thể loại 'Tiểu thuyết' đã được mượn ít nhất một lần 
select b.book_id, b.title, b.category, count(l.book_id) countloanss
from Books b
join Loans l on l.book_id = b.book_id
group by book_id
having b.category = 'Tiểu thuyết' and countloanss >= 1; 

 

 
 
 
  







