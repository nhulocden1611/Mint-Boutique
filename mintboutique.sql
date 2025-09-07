-- ==============================
-- 1. Tạo Database
-- ==============================
CREATE DATABASE mint_boutique;
GO
USE mint_boutique;
GO

-- ==============================
-- 2. Bảng mau_sac
-- ==============================
CREATE TABLE mau_sac (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ma VARCHAR(10) NOT NULL,
	ten NVARCHAR(30) DEFAULT '',
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1
);
GO

-- ==============================
-- 3. Bảng size
-- ==============================
CREATE TABLE size (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ma VARCHAR(10) NOT NULL,
	ten NVARCHAR(30) DEFAULT '',
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1
);
GO

-- ==============================
-- 4. Bảng thuong_hieu
-- ==============================
CREATE TABLE thuong_hieu (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ma VARCHAR(10) NOT NULL,
	ten NVARCHAR(30) DEFAULT '',
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1
);
GO

-- ==============================
-- 5. Bảng xuat_xu
-- ==============================
CREATE TABLE xuat_xu (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ma VARCHAR(10) NOT NULL,
	ten NVARCHAR(30) DEFAULT '',
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1
);
GO

-- ==============================
-- 6. Bảng chat_lieu
-- ==============================
CREATE TABLE chat_lieu (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ma VARCHAR(10) NOT NULL,
	ten NVARCHAR(30) DEFAULT '',
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1
);
GO

-- ==============================
-- 7. Bảng co_ao
-- ==============================
CREATE TABLE co_ao (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ma VARCHAR(10) NOT NULL,
	ten NVARCHAR(30) DEFAULT '',
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1
);
GO

-- ==============================
-- 8. Bảng san_pham
-- ==============================
CREATE TABLE san_pham (
	id INT IDENTITY(1,1) PRIMARY KEY,
	id_thuong_hieu INT,
	id_xuat_xu INT,
	id_chat_lieu INT,
	id_co_ao INT,
	ma VARCHAR(10) NOT NULL,
	ten NVARCHAR(30) DEFAULT '',
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1,
	FOREIGN KEY (id_thuong_hieu) REFERENCES thuong_hieu(id),
	FOREIGN KEY (id_xuat_xu) REFERENCES xuat_xu(id),
	FOREIGN KEY (id_chat_lieu) REFERENCES chat_lieu(id),
	FOREIGN KEY (id_co_ao) REFERENCES co_ao(id)
);
GO

-- ==============================
-- 9. Bảng anh
-- ==============================
CREATE TABLE anh (
	id INT IDENTITY(1,1) PRIMARY KEY,
	id_san_pham INT,
	anh_url NVARCHAR(255) DEFAULT '',
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1,
	FOREIGN KEY (id_san_pham) REFERENCES san_pham(id)
);
GO

-- ==============================
-- 10. Bảng khuyen_mai
-- ==============================
CREATE TABLE khuyen_mai (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ma VARCHAR(10) NOT NULL,
	ten NVARCHAR(30) DEFAULT '',
	gia_tri_giam FLOAT DEFAULT 0,
	ngay_bat_dau DATETIME,
	ngay_ket_thuc DATETIME,
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1
);
GO

-- ==============================
-- 11. Bảng san_pham_chi_tiet
-- ==============================
CREATE TABLE san_pham_chi_tiet (
	id INT IDENTITY(1,1) PRIMARY KEY,
	id_san_pham INT,
	id_khuyen_mai INT,
	id_mau_sac INT,
	id_size INT,
	ma VARCHAR(10) NOT NULL,
	gia FLOAT DEFAULT 0,
	so_luong INT DEFAULT 0,
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1,
	FOREIGN KEY (id_san_pham) REFERENCES san_pham(id),
	FOREIGN KEY (id_khuyen_mai) REFERENCES khuyen_mai(id),
	FOREIGN KEY (id_mau_sac) REFERENCES mau_sac(id),
	FOREIGN KEY (id_size) REFERENCES size(id)
);
GO

-- ==============================
-- 12. Bảng voucher
-- ==============================
CREATE TABLE voucher (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ma VARCHAR(10) NOT NULL,
	ten NVARCHAR(30) DEFAULT '',
	so_luong INT,
	hinh_thuc_giam BIT DEFAULT 1,
	gia_tri_giam FLOAT DEFAULT 0,
	don_toi_thieu FLOAT DEFAULT 0,
	giam_toi_da FLOAT DEFAULT 0,
	ngay_bat_dau DATETIME,
	ngay_ket_thuc DATETIME,
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1
);
GO

-- ==============================
-- 13. Bảng vai_tro
-- ==============================
CREATE TABLE vai_tro (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ten NVARCHAR(250) DEFAULT '',
	trang_thai INT DEFAULT 1
);
GO

-- ==============================
-- 14. Bảng nhan_vien
-- ==============================
CREATE TABLE nhan_vien (
	id INT IDENTITY(1,1) PRIMARY KEY,
	id_vai_tro INT,
	ma VARCHAR(10) NOT NULL,
	ten NVARCHAR(30) DEFAULT '',
	gioi_tinh BIT DEFAULT 1,
	ngay_sinh DATE,
	email NVARCHAR(50),
	so_dien_thoai VARCHAR(15),
	tai_khoan VARCHAR(30),
	mat_khau VARCHAR(100),
	anh VARCHAR(50),
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1,
	FOREIGN KEY (id_vai_tro) REFERENCES vai_tro(id)
);
GO

-- ==============================
-- 15. Bảng khach_hang
-- ==============================
CREATE TABLE khach_hang (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ma AS ('KH' + RIGHT('0000' + CAST(ID AS VARCHAR(4)), 4)) PERSISTED,
	ten NVARCHAR(30) DEFAULT '',
	gioi_tinh BIT DEFAULT 1,
	email VARCHAR(255),
	so_dien_thoai VARCHAR(15),
	mat_khau VARCHAR(30),
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1,
	otp_hash TEXT NULL,
	trang_thai_otp INT NULL
);
GO

-- ==============================
-- 16. Bảng dia_chi_khach_hang
-- ==============================
CREATE TABLE dia_chi_khach_hang (
	id INT IDENTITY(1,1) PRIMARY KEY,
	id_khach_hang INT,
	ten_nguoi_nhan NVARCHAR(50) DEFAULT '',
	sdt_nguoi_nhan VARCHAR(15) DEFAULT '',
	dia_chi_cu_the VARCHAR(20) DEFAULT '',
	phuong_xa NVARCHAR(20) DEFAULT '',
	quan_huyen NVARCHAR(20) DEFAULT '',
	tinh_thanh_pho NVARCHAR(20) DEFAULT '',
	mo_ta NVARCHAR(255) DEFAULT '',
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1,
	FOREIGN KEY (id_khach_hang) REFERENCES khach_hang(id)
);
GO

-- ==============================
-- 17. Bảng gio_hang_chi_tiet
-- ==============================
CREATE TABLE gio_hang_chi_tiet (
	id INT IDENTITY(1,1) PRIMARY KEY,
	id_khach_hang INT,
	id_san_pham_chi_tiet INT,
	so_luong INT DEFAULT 0,
	don_gia FLOAT DEFAULT 0,
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1,
	FOREIGN KEY (id_khach_hang) REFERENCES khach_hang(id),
	FOREIGN KEY (id_san_pham_chi_tiet) REFERENCES san_pham_chi_tiet(id)
);
GO

-- ==============================
-- 18. Bảng phuong_thuc_thanh_toan
-- ==============================
CREATE TABLE phuong_thuc_thanh_toan (
	id INT IDENTITY(1,1) PRIMARY KEY,
	ten NVARCHAR(30),
	trang_thai INT DEFAULT 1
);
GO

-- ==============================
-- 19. Bảng hoa_don
-- ==============================
CREATE TABLE hoa_don (
	id INT IDENTITY(1,1) PRIMARY KEY,
	id_khach_hang INT,
	id_nhan_vien INT,
	id_voucher INT,
	id_phuong_thuc_thanh_toan INT,
	ma VARCHAR(50) NOT NULL,
	ten_nguoi_nhan NVARCHAR(50) DEFAULT '',
	sdt_nguoi_nhan VARCHAR(15) DEFAULT '',
	dia_chi_nhan_hang NVARCHAR(255) DEFAULT '',
	phi_van_chuyen FLOAT DEFAULT 0,
	tong_tien_truoc_voucher FLOAT DEFAULT 0,
	tong_tien_thanh_toan FLOAT DEFAULT 0,
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1,
	ghi_chu NVARCHAR(255),
	FOREIGN KEY (id_khach_hang) REFERENCES khach_hang(id),
	FOREIGN KEY (id_nhan_vien) REFERENCES nhan_vien(id),
	FOREIGN KEY (id_voucher) REFERENCES voucher(id),
	FOREIGN KEY (id_phuong_thuc_thanh_toan) REFERENCES phuong_thuc_thanh_toan(id)
);
GO

-- ==============================
-- 20. Bảng hoa_don_chi_tiet
-- ==============================
CREATE TABLE hoa_don_chi_tiet (
	id INT IDENTITY(1,1) PRIMARY KEY,
	id_hoa_don INT,
	id_san_pham_chi_tiet INT,
	ma VARCHAR(50) NOT NULL,
	so_luong INT DEFAULT 0,
	don_gia FLOAT DEFAULT 0,
	ngay_sua DATETIME,
	ngay_tao DATETIME,
	trang_thai INT DEFAULT 1,
	FOREIGN KEY (id_hoa_don) REFERENCES hoa_don(id),
	FOREIGN KEY (id_san_pham_chi_tiet) REFERENCES san_pham_chi_tiet(id)
);
GO

-- ==============================
-- PHẦN INSERT DỮ LIỆU
-- ==============================

USE dream_store;
GO

-- 1. mau_sac
INSERT INTO mau_sac (ma, ten, ngay_tao) VALUES
('MS01', N'Đỏ', GETDATE()),
('MS02', N'Xanh', GETDATE()),
('MS03', N'Vàng', GETDATE()),
('MS04', N'Đen', GETDATE()),
('MS05', N'Trắng', GETDATE());

-- 2. size
INSERT INTO size (ma, ten, ngay_tao) VALUES
('S01', 'S', GETDATE()),
('S02', 'M', GETDATE()),
('S03', 'L', GETDATE()),
('S04', 'XL', GETDATE()),
('S05', 'XXL', GETDATE());

-- 3. thuong_hieu
INSERT INTO thuong_hieu (ma, ten, ngay_tao) VALUES
('TH01', N'Nike', GETDATE()),
('TH02', N'Adidas', GETDATE()),
('TH03', N'Puma', GETDATE()),
('TH04', N'Uniqlo', GETDATE()),
('TH05', N'Gucci', GETDATE());

-- 4. xuat_xu
INSERT INTO xuat_xu (ma, ten, ngay_tao) VALUES
('XX01', N'Việt Nam', GETDATE()),
('XX02', N'Mỹ', GETDATE()),
('XX03', N'Nhật Bản', GETDATE()),
('XX04', N'Trung Quốc', GETDATE()),
('XX05', N'Hàn Quốc', GETDATE());

-- 5. chat_lieu
INSERT INTO chat_lieu (ma, ten, ngay_tao) VALUES
('CL01', N'Cotton', GETDATE()),
('CL02', N'Polyester', GETDATE()),
('CL03', N'Len', GETDATE()),
('CL04', N'Denim', GETDATE()),
('CL05', N'Da', GETDATE());

-- 6. co_ao
INSERT INTO co_ao (ma, ten, ngay_tao) VALUES
('CA01', N'Cổ tròn', GETDATE()),
('CA02', N'Cổ tim', GETDATE()),
('CA03', N'Cổ polo', GETDATE()),
('CA04', N'Cổ sơ mi', GETDATE()),
('CA05', N'Cổ lọ', GETDATE());

-- 7. san_pham
INSERT INTO san_pham (id_thuong_hieu, id_xuat_xu, id_chat_lieu, id_co_ao, ma, ten, ngay_tao) VALUES
(1,1,1,1,'SP01',N'Áo thun Nike',GETDATE()),
(2,2,2,2,'SP02',N'Áo khoác Adidas',GETDATE()),
(3,3,3,3,'SP03',N'Áo len Puma',GETDATE()),
(4,4,4,4,'SP04',N'Áo sơ mi Uniqlo',GETDATE()),
(5,5,5,5,'SP05',N'Áo da Gucci',GETDATE());

-- 8. anh
INSERT INTO anh (id_san_pham, anh_url, ngay_tao) VALUES
(1,'nike1.jpg',GETDATE()),
(2,'adidas1.jpg',GETDATE()),
(3,'puma1.jpg',GETDATE()),
(4,'uniqlo1.jpg',GETDATE()),
(5,'gucci1.jpg',GETDATE());

-- 9. khuyen_mai
INSERT INTO khuyen_mai (ma, ten, gia_tri_giam, ngay_bat_dau, ngay_ket_thuc, ngay_tao) VALUES
('KM01',N'Giảm 10%',10,GETDATE(),DATEADD(DAY,10,GETDATE()),GETDATE()),
('KM02',N'Giảm 20%',20,GETDATE(),DATEADD(DAY,20,GETDATE()),GETDATE()),
('KM03',N'Giảm 30%',30,GETDATE(),DATEADD(DAY,30,GETDATE()),GETDATE()),
('KM04',N'Giảm 40%',40,GETDATE(),DATEADD(DAY,40,GETDATE()),GETDATE()),
('KM05',N'Giảm 50%',50,GETDATE(),DATEADD(DAY,50,GETDATE()),GETDATE());

-- 10. san_pham_chi_tiet
INSERT INTO san_pham_chi_tiet (id_san_pham, id_khuyen_mai, id_mau_sac, id_size, ma, gia, so_luong, ngay_tao) VALUES
(1,1,1,1,'SPCT01',199000,10,GETDATE()),
(2,2,2,2,'SPCT02',299000,15,GETDATE()),
(3,3,3,3,'SPCT03',399000,20,GETDATE()),
(4,4,4,4,'SPCT04',499000,12,GETDATE()),
(5,5,5,5,'SPCT05',999000,8,GETDATE());

-- 11. voucher
INSERT INTO voucher (ma, ten, so_luong, hinh_thuc_giam, gia_tri_giam, don_toi_thieu, giam_toi_da, ngay_bat_dau, ngay_ket_thuc, ngay_tao) VALUES
('VC01',N'Voucher 50K',100,1,50000,200000,50000,GETDATE(),DATEADD(DAY,30,GETDATE()),GETDATE()),
('VC02',N'Voucher 10%',200,0,10,100000,100000,GETDATE(),DATEADD(DAY,20,GETDATE()),GETDATE()),
('VC03',N'Voucher 20%',50,0,20,300000,200000,GETDATE(),DATEADD(DAY,40,GETDATE()),GETDATE()),
('VC04',N'Voucher 100K',30,1,100000,500000,100000,GETDATE(),DATEADD(DAY,50,GETDATE()),GETDATE()),
('VC05',N'Voucher 5%',500,0,5,50000,50000,GETDATE(),DATEADD(DAY,60,GETDATE()),GETDATE());

-- 12. vai_tro
INSERT INTO vai_tro (ten) VALUES
(N'Quản lý'),
(N'Nhân viên');

-- 13. nhan_vien
INSERT INTO nhan_vien (id_vai_tro, ma, ten, gioi_tinh, ngay_sinh, email, so_dien_thoai, tai_khoan, mat_khau, anh, ngay_tao) VALUES
(1,'NV01',N'Nguyễn Văn A',1,'1990-01-01','a@example.com','0900000001','nva','123456','/images/nhanvien/nv01.jpg',GETDATE()),
(2,'NV02',N'Trần Thị B',0,'1992-02-02','b@example.com','0900000002','ttb','123456','/images/nhanvien/nv02.jpg',GETDATE()),
(2,'NV03',N'Lê Văn C',1,'1993-03-03','c@example.com','0900000003','lvc','123456','/images/nhanvien/nv03.jpg',GETDATE()),
(2,'NV04',N'Phạm Thị D',0,'1995-04-04','d@example.com','0900000004','ptd','123456','/images/nhanvien/nv04.jpg',GETDATE()),
(2,'NV05',N'Hoàng Văn E',1,'1998-05-05','e@example.com','0900000005','hve','123456','/images/nhanvien/nv05.jpg',GETDATE());
UPDATE khach_hang
SET ten = NULL,
    gioi_tinh = NULL,
    email = NULL,
    so_dien_thoai = NULL,
    mat_khau = NULL
WHERE id = 1;
UPDATE khach_hang
SET ten = N'Khách vãng lai',
    gioi_tinh = NULL,
    email = NULL,
    so_dien_thoai = NULL,
    mat_khau = NULL
WHERE id = 1;

DELETE FROM dia_chi_khach_hang WHERE id_khach_hang = 1;
DELETE FROM khach_hang WHERE id = 1;
-- Tạo khách hàng vãng lai mặc định (id = 1, không có tên)
SET IDENTITY_INSERT khach_hang ON;

INSERT INTO khach_hang (id, ten, gioi_tinh, email, so_dien_thoai, mat_khau, ngay_tao) VALUES
(1, NULL, NULL, NULL, NULL, NULL, GETDATE());

SET IDENTITY_INSERT khach_hang OFF;
-- 14. khach_hang
INSERT INTO khach_hang (ten, gioi_tinh, email, so_dien_thoai, mat_khau, ngay_tao) VALUES
(N'Nguyễn Văn F',1,'f@example.com','0900000006','123456',GETDATE()),
(N'Trần Thị G',0,'g@example.com','0900000007','123456',GETDATE()),
(N'Lê Văn H',1,'h@example.com','0900000008','123456',GETDATE()),
(N'Phạm Thị I',0,'i@example.com','0900000009','123456',GETDATE()),
(N'Hoàng Văn J',1,'j@example.com','0900000010','123456',GETDATE());

-- 15. dia_chi_khach_hang
INSERT INTO dia_chi_khach_hang (id_khach_hang, ten_nguoi_nhan, sdt_nguoi_nhan, dia_chi_cu_the, phuong_xa, quan_huyen, tinh_thanh_pho, ngay_tao) VALUES
(1,N'Nguyễn Văn F','0900000006',N'123 Đường A',N'Phường 1',N'Quận 1',N'TP.HCM',GETDATE()),
(2,N'Trần Thị G','0900000007',N'456 Đường B',N'Phường 2',N'Quận 2',N'TP.HCM',GETDATE()),
(3,N'Lê Văn H','0900000008',N'789 Đường C',N'Phường 3',N'Quận 3',N'TP.HCM',GETDATE()),
(4,N'Phạm Thị I','0900000009',N'321 Đường D',N'Phường 4',N'Quận 4',N'TP.HCM',GETDATE()),
(5,N'Hoàng Văn J','0900000010',N'654 Đường E',N'Phường 5',N'Quận 5',N'TP.HCM',GETDATE());
-- Chỉ chạy 1 lần nếu chưa có


-- 16. gio_hang_chi_tiet
INSERT INTO gio_hang_chi_tiet (id_khach_hang, id_san_pham_chi_tiet, so_luong, don_gia, ngay_tao) VALUES
(1,1,2,199000,GETDATE()),
(2,2,1,299000,GETDATE()),
(3,3,3,399000,GETDATE()),
(4,4,1,499000,GETDATE()),
(5,5,2,999000,GETDATE());

-- 17. phuong_thuc_thanh_toan
INSERT INTO phuong_thuc_thanh_toan (ten) VALUES
(N'Thanh toán khi nhận hàng'),
(N'Tiền mặt'),
(N'Chuyển khoản'),
(N'VN Pay');


-- 18. hoa_don
INSERT INTO hoa_don (id_khach_hang, id_nhan_vien, id_voucher, id_phuong_thuc_thanh_toan, ma, ten_nguoi_nhan, sdt_nguoi_nhan, dia_chi_nhan_hang, phi_van_chuyen, tong_tien_truoc_voucher, tong_tien_thanh_toan, ngay_tao) VALUES
(1,1,1,1,'HD01',N'Nguyễn Văn F','0900000006',N'123 Đường A, TP.HCM',20000,398000,348000,GETDATE()),
(2,2,2,2,'HD02',N'Trần Thị G','0900000007',N'456 Đường B, TP.HCM',20000,299000,239000,GETDATE()),
(3,3,3,3,'HD03',N'Lê Văn H','0900000008',N'789 Đường C, TP.HCM',30000,1197000,897000,GETDATE()),
(4,4,4,4,'HD04',N'Phạm Thị I','0900000009',N'321 Đường D, TP.HCM',25000,499000,399000,GETDATE()),
(1,1,1,1,'HD05',N'Hoàng Văn J','0900000010',N'654 Đường E, TP.HCM',50000,999000,949000,GETDATE());

-- 19. hoa_don_chi_tiet
INSERT INTO hoa_don_chi_tiet (id_hoa_don, id_san_pham_chi_tiet, ma, so_luong, don_gia, ngay_tao) VALUES
(1,1,'HDCT01',2,199000,GETDATE()),
(2,2,'HDCT02',1,299000,GETDATE()),
(3,3,'HDCT03',3,399000,GETDATE()),
(4,4,'HDCT04',1,499000,GETDATE()),
(5,5,'HDCT05',1,999000,GETDATE());
