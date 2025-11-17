@@ -0,0 +1,304 @@
/*
*/
-- Bài 1
create database session5;  
create table KhachHang(
	MaKh INT,
	HoTen varchar(255),
	email varchar(255),
	SoDienThoai varchar(15),
	NgayDangKy date 
);
insert into KhachHang ( MaKH, HoTen, Email, SoDienThoai, NgayDangKy)
Values (1,'Nguyễn Văn An', 'an.nguyen@gmail.com', '0901234567', '2023-10-25'),
(2,'Trần Thị Bình', 'binh.tran@gmail.com','0912345678', '2023-10-26'),
(3,'Lê Minh Cường','cuong.le@gmail.com','098765432321','2023-11-01');
insert into KhachHang ( MaKH, HoTen, Email, SoDienThoai, NgayDangKy)
values (4,'Phạm Thị Dung','dung.pham@gmail.com','09345678901','2023-11-02'),
(5,'Hoàng Văn Em','em.hoang@gmail.com','0945678901','2023-11-03');
select s.HoTen, s.Email
from khachhang s
-- Bai2
create database bookstore;
CREATE TABLE Sach (
    MaSach VARCHAR(10) primary key ,
    TenSach VARCHAR(255),
    TacGia VARCHAR(255),
    TheLoai VARCHAR(100),
    GiaBan INT
);
insert into sach ( MaSach, TenSach, TacGia, TheLoai, GiaBan) 
values ('SGK01','Đắc Nhân Tâm', 'Sale Carnegie','Kỹ Năng Sống', 120000),
('SVK02','Nhà Gỉa Kim','Paulo Coelho','Văn học', 89000),
('STN03','Lược sử loài người','Yuval noal Harari','Lịch sử',150000),
('SKD04','Tư duy nhanh và chậm','Daniel Kahneman','Kinh Doanh',99000);
update sach
set GiaBan=180000
WHERE MaSach='SKD04';
UPDATE sach
set TacGia= 'PauloCoelho'
WHERE MaSach='SVK02';
DELETE from sach
where masach ='SGK01';
select *
FROM SACH
-- Bài 3
create database orders;
create table DonHang (
	MaDonHang int,
	NgayDatHang date,
    TongGiaTri int,
    ThanhPhoGiaoHang varchar(100)
);
insert into DonHang (MaDonHang, NgayDatHang, TongGiaTri, ThanhPhoGiaoHang)
 values (101,'2023-10-15',1500000,'Hà Nội'),
 (102,'2023-10-18',800000,'Đà Nẵng'),
 (103,'2023-10-20',2200000,'TP.Hồ Chí Minh'),
 (104,'2023-10-22',750000,'Hà Nội'),
 (105,'2023-10-25',3100000,'TP.Hồ Chí Minh');
select *
from DonHang
where TongGiaTri>1000000;

select *
from DonHang
where ThanhPhoGiaoHang='TP.Hồ Chí Minh';

select *
from DonHang
order by TongGiaTri desc;

select distinct ThanhPhoGiaoHang
from DonHang;

-- Bài 4
create table NhanVien (
	MaNV varchar(10),
    HoTen varchar(255),
    PhongBan varchar(100),
    ChucVu varchar(100),
    NamSinh int
);
INSERT INTO NhanVien (MaNV, HoTen, PhongBan, ChucVu, NamSinh) VALUES
('NV01', 'Trần Văn Mạnh', 'Kinh doanh', 'Nhân viên', 1995),
('NV02', 'Lê Thị Hoa', 'Marketing', 'Trưởng phòng', 1990),
('NV03', 'Nguyễn Anh Dũng', 'Kinh doanh', 'Nhân viên', 1998),
('NV04', 'Phạm Thị Lan', 'Nhân sự', 'Chuyên viên', 1992),
('NV05', 'Hoàng Minh Tuấn', 'Kỹ thuật', 'Trưởng nhóm', 1991);
SELECT *
FROM NhanVien
WHERE PhongBan='Kinh doanh'
  AND NamSinh<1996;
  SELECT *
FROM NhanVien
WHERE ChucVu='Trưởng phòng'
   OR ChucVu='Trưởng nhóm';
   SELECT *
FROM NhanVien
WHERE PhongBan <> 'Kỹ thuật';
SELECT *
FROM NhanVien
WHERE PhongBan='Marketing'
  AND ChucVu='Trưởng phòng';
  
-- Bài 5
CREATE TABLE KhachHangThanThiet (
 MaKH INT,
 HoTen VARCHAR(255),
 ThanhPho VARCHAR(100),
 TongChiTieu INT,
 SoDonHang INT,
 LanCuoiMuaHang DATE
);

INSERT INTO KhachHangThanThiet (MaKH, HoTen, ThanhPho, TongChiTieu, SoDonHang, LanCuoiMuaHang) VALUES
(1, 'Nguyễn Thị Mai', 'Hà Nội', 15000000, 12, '2023-10-28'),
(2, 'Trần Văn Nam', 'TP. Hồ Chí Minh', 25000000, 20, '2023-10-15'),
(3, 'Lê Minh Anh', 'Hà Nội', 3000000, 2, '2023-10-05'),
(4, 'Phạm Hồng Nhung', 'Đà Nẵng', 8000000, 8, '2023-05-20'),
(5, 'Hoàng Tuấn Kiệt', 'Hà Nội', 18000000, 15, '2023-09-30'),
(6, 'Vũ Bích Phương', 'TP. Hồ Chí Minh', 4500000, 3, '2023-04-11');

SELECT *
FROM KhachHangThanThiet
WHERE TongChiTieu > 10000000
AND SoDonHang >= 10
ORDER BY TongChiTieu DESC;

SELECT *
FROM KhachHangThanThiet
WHERE ThanhPho = 'Hà Nội'
AND SoDonHang < 5
AND TongChiTieu > 2000000;

SELECT *
FROM KhachHangThanThiet
WHERE LanCuoiMuaHang < '2023-09-01';

UPDATE KhachHangThanThiet
SET ThanhPho = 'Khách hàng cũ'
WHERE LanCuoiMuaHang < '2023-09-01';
SET SQL_SAFE_UPDATES = 0;

-- Bài 6
CREATE TABLE SanPham (
 MaSP VARCHAR(10),
 TenSP VARCHAR(255),
 DanhMuc VARCHAR(100),
 SoLuongTon INT,
 NhaCungCap VARCHAR(100),
 NgayNhapKho DATE,
 TrangThai VARCHAR(50)
);

INSERT INTO SanPham (MaSP, TenSP, DanhMuc, SoLuongTon, NhaCungCap, NgayNhapKho, TrangThai) VALUES
('DB001', 'Nồi chiên không dầu', 'Đồ bếp', 25, 'Sunhouse Group', '2023-03-15', 'Bán chạy'),
('DD002', 'Máy sấy tóc', 'Điện gia dụng', 50, 'Philips VN', '2023-09-05', 'Hàng mới'),
('DB003', 'Bộ dao làm bếp', 'Đồ bếp', 15, 'Elmich', '2023-02-20', 'Bán chạy'),
('TT004', 'Bàn ủi hơi nước', 'Thiết bị tiện ích', 30, 'Philips VN', '2023-08-10', 'Bán chạy'),
('DB005', 'Máy xay sinh tố', 'Đồ bếp', 8, 'Sunhouse Group', '2023-04-01', 'Tồn kho');

UPDATE SanPham
SET NhaCungCap = 'Tập đoàn Sunhouse'
WHERE NhaCungCap = 'Sunhouse Group';

SELECT *
FROM SanPham
WHERE DanhMuc = 'Đồ bếp'
AND NgayNhapKho < '2023-05-01';

UPDATE SanPham
SET TrangThai = 'Xả hàng tồn kho'
WHERE DanhMuc = 'Đồ bếp'
AND NgayNhapKho < '2023-05-01';

SELECT *
FROM SanPham 
WHERE TrangThai = 'Xả hàng tồn kho'
OR SoLuongTon < 10
ORDER BY SoLuongTon ASC;

-- Bài 7 
SELECT customer_id, amount, payment_date
FROM sakila.payment
WHERE payment_date > '2005-08-01'
AND amount > 9.00
ORDER BY amount DESC;

SELECT payment_id, customer_id, staff_id, amount
FROM sakila.payment
WHERE amount = 0.00
OR (staff_id = 1 AND amount > 10.00)
ORDER BY customer_id ASC;

/* 
PHÂN TÍCH & NHẬN ĐỊNH

1. Khách hàng VIP:
   - Các giao dịch có giá trị trên 9.00 và sau 2005-08-01 cho thấy nhóm khách hàng chi tiêu mạnh 
     thường thực hiện thanh toán với giá trị cao.
   - Việc sắp xếp kết quả theo amount DESC giúp quản lý nhanh chóng xác định được những khách hàng 
     chi tiêu nhiều nhất, hỗ trợ cho việc lập danh sách khách hàng VIP hoặc triển khai chương trình ưu đãi.

2. Giao dịch bất ngờ (amount = 0.00):
   - Giao dịch 0.00 có thể xuất hiện do chương trình khuyến mãi, cho thuê miễn phí, đổi trả, 
     hoặc lỗi hệ thống khi xử lý thanh toán.
   - Quản lý cửa hàng cần theo dõi kỹ loại giao dịch này vì chúng có thể ảnh hưởng đến doanh thu 
     và phản ánh vấn đề trong hệ thống thanh toán.

3. Hiệu suất nhân viên (staff_id = 1):
   - Việc nhân viên số 1 xử lý nhiều giao dịch với giá trị cao có thể là dấu hiệu năng suất tốt 
     hoặc cho thấy họ được phân bổ vào ca/bộ phận có giao dịch lớn.
   - Để đánh giá chính xác, cần thêm thông tin: tổng số giao dịch mỗi nhân viên, doanh số trung bình, 
     thời gian làm việc, số ca trực, và mức độ hài lòng của khách hàng khi giao dịch với nhân viên đó.
*/ 
------ bài 8 -------

INSERT INTO sakila.customer (store_id,first_name,last_name,email,address_id,active )
VALUES (2,'ANNA','HILL','ANNA.HILL@sakilacustomer.org', 5, 1);

UPDATE sakila.customer
SET email = REPLACE(email, '@sakilacustomer.org', '@sakilacustomer.com')
WHERE first_name = 'JENNIFER';

UPDATE sakila.customer
SET active = 0
WHERE customer_id = 25;

/*
SOFT DELETE vs HARD DELETE

1. Giữ lại lịch sử giao dịch:
   - Trong các hệ thống kinh doanh như Sakila, khách hàng đã từng thuê phim, trả phim, và thanh toán.
   - Nếu xóa vĩnh viễn bằng DELETE, các bảng liên quan (payment, rental) có thể bị mất mối quan hệ
     hoặc gây lỗi khóa ngoại (foreign key).
   → Soft delete giúp giữ toàn bộ lịch sử giao dịch để phục vụ báo cáo và kiểm tra sau này.

2. Hỗ trợ khôi phục tài khoản:
   - Nhiều khách hàng quay lại sau thời gian dài ngừng sử dụng.
   - Nếu dữ liệu bị xóa vĩnh viễn, phải tạo lại từ đầu và mất dữ liệu cũ.
   → Soft delete cho phép kích hoạt lại chỉ bằng một UPDATE.

3. Phục vụ phân tích dữ liệu:
   - Dữ liệu khách hàng không hoạt động vẫn rất quan trọng cho phân tích churn rate (tỷ lệ rời bỏ),
     phân khúc khách hàng, và dự đoán doanh thu.
   - Nếu xóa cứng, doanh nghiệp mất dữ liệu quý giá phục vụ BI & Data Analytics.

Vì vậy, trong nhiều hệ thống, soft delete được ưu tiên vì tính an toàn, ổn định, và giá trị phân tích.
*/


-- Bài 9
SELECT film_id, title, rating, length, rental_rate
FROM sakila.film
WHERE (rating = 'PG' OR rating = 'G')
AND length > 100
AND rental_rate >= 2.99
ORDER BY rental_rate DESC;

UPDATE sakila.film
SET rental_rate = rental_rate / 2
WHERE (rating = 'PG' OR rating = 'G')
AND length > 100
AND rental_rate >= 2.99;

/*
PHÂN TÍCH RỦI RO — HOÀN TÁC — CẢI TIẾN
1. RỦI RO LỚN NHẤT KHI UPDATE KHÔNG ĐÚNG WHERE:
   - Nếu chạy UPDATE mà quên mệnh đề WHERE, hoặc viết sai điều kiện,
     hệ thống sẽ cập nhật TẤT CẢ các bộ phim trong bảng film.
   - Điều này có thể khiến toàn bộ giá thuê bị giảm 50%, gây thiệt hại
     lớn về doanh thu, làm sai lệch các chiến dịch khuyến mãi và
     phá vỡ cấu trúc định giá của toàn bộ cửa hàng.
   - Hậu quả:
       • Mất doanh thu ngay lập tức.
       • Phát sinh lỗi định giá trên website/cửa hàng.
       • Ảnh hưởng đến báo cáo tài chính và kế hoạch marketing.
2. KẾ HOẠCH HOÀN TÁC (ROLLBACK PLAN)
   Nếu phát hiện sai sót sau khi chạy UPDATE ở Nhiệm vụ 2,
   có thể hoàn tác bằng cách nhân đôi lại rental_rate
   (giả sử chỉ giảm đúng 50% và chưa có thay đổi nào khác):
   -- LỆNH HOÀN TÁC:
   UPDATE sakila.film
   SET rental_rate = rental_rate * 2
   WHERE (rating = 'PG' OR rating = 'G')
   AND length > 100
   AND rental_rate < 2.99; 
   -- Lưu ý: rental_rate < 2.99 sau giảm → dùng điều kiện này để chọn đúng dòng.
   Lý do cần kế hoạch hoàn tác:
   - Đảm bảo an toàn dữ liệu trong các chiến dịch cập nhật hàng loạt.
   - Cho phép khôi phục nhanh chóng để giảm thiểu tác động kinh doanh.
   - Là yêu cầu bắt buộc trong quy trình quản trị dữ liệu chuyên nghiệp
     để đảm bảo tính chính xác và minh bạch.
3. ĐỀ XUẤT CẢI TIẾN QUY TRÌNH
   Để chiến dịch trong tương lai an toàn hơn:
   - Tạo thêm cột original_rental_rate để lưu trữ giá gốc:
       ALTER TABLE film ADD COLUMN original_rental_rate DECIMAL(4,2);
   - Trước khi UPDATE, sao chép giá gốc:
       UPDATE film SET original_rental_rate = rental_rate;
   - Kiểm thử bằng SELECT trước khi chạy UPDATE chính.
   - Yêu cầu phê duyệt từ bộ phận quản lý trước khi chạy lệnh UPDATE.
   - Sử dụng giao dịch (BEGIN; COMMIT; ROLLBACK;) nếu hệ thống hỗ trợ.
*/