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

USE mint_boutique
GO
-- ==============================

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
('S03', 'L', GETDATE());
INSERT INTO size (ma, ten, ngay_tao) VALUES
('SZ28', '28', GETDATE()),
('SZ29', '29', GETDATE()),
('SZ30', '30', GETDATE()),
('SZ31', '31', GETDATE()),
('SZ32', '32', GETDATE());
-- 3. thuong_hieu
INSERT INTO thuong_hieu (ma, ten, ngay_tao) VALUES
('TH01', N'Nike', GETDATE()),
('TH02', N'Adidas', GETDATE()),
('TH03', N'Uniqlo', GETDATE());

-- 4. xuat_xu
INSERT INTO xuat_xu (ma, ten, ngay_tao) VALUES
('XX01', N'Việt Nam', GETDATE()),
('XX02', N'Mỹ', GETDATE()),
('XX03', N'Nhật Bản', GETDATE());

-- 5. chat_lieu
INSERT INTO chat_lieu (ma, ten, ngay_tao) VALUES
('CL01', N'Cotton', GETDATE()),
('CL02', N'Polyester', GETDATE()),
('CL03', N'Denim', GETDATE());

-- 6. co_ao (thay như loại sản phẩm)
INSERT INTO co_ao (ma, ten, ngay_tao) VALUES
('LSP01', N'Áo thun', GETDATE()),
('LSP02', N'Áo sơ mi', GETDATE()),
('LSP03', N'Quần jean', GETDATE());

-- 7. san_pham
INSERT INTO san_pham (id_thuong_hieu, id_xuat_xu, id_chat_lieu, id_co_ao, ma, ten, ngay_tao) VALUES
(1,1,1,1,'SP01',N'Áo thun Nike',GETDATE()),
(2,2,2,2,'SP02',N'Áo sơ mi Adidas',GETDATE()),
(3,3,3,3,'SP03',N'Quần jean Uniqlo',GETDATE());

-- 8. anh
INSERT INTO anh (id_san_pham, anh_url, ngay_tao) VALUES
(1,'nike1.jpg',GETDATE()),
(2,'adidas1.jpg',GETDATE()),
(3,'uniqlo1.jpg',GETDATE());

-- 9. khuyen_mai
INSERT INTO khuyen_mai (ma, ten, gia_tri_giam, ngay_bat_dau, ngay_ket_thuc, ngay_tao) VALUES
('KM01',N'Giảm 10%',10,GETDATE(),DATEADD(DAY,10,GETDATE()),GETDATE());

-- 10. san_pham_chi_tiet
INSERT INTO san_pham_chi_tiet (id_san_pham, id_khuyen_mai, id_mau_sac, id_size, ma, gia, so_luong, ngay_tao) VALUES
(1,1,1,1,'SPCT01',199000,10,GETDATE()),
(2,1,2,2,'SPCT02',299000,15,GETDATE()),
(3,1,3,3,'SPCT03',399000,20,GETDATE());

-- 11. voucher
INSERT INTO voucher (ma, ten, so_luong, hinh_thuc_giam, gia_tri_giam, don_toi_thieu, giam_toi_da, ngay_bat_dau, ngay_ket_thuc, ngay_tao) VALUES
('VC01',N'Voucher 50K',100,1,50000,200000,50000,GETDATE(),DATEADD(DAY,30,GETDATE()),GETDATE());

-- 12. vai_tro
INSERT INTO vai_tro (ten) VALUES
(N'Quản lý'),
(N'Nhân viên');

-- 13. nhan_vien
INSERT INTO nhan_vien (id_vai_tro, ma, ten, gioi_tinh, ngay_sinh, email, so_dien_thoai, tai_khoan, mat_khau, ngay_tao) VALUES
(1,'NV01',N'Nguyễn Văn An',1,'1990-01-01','nguyenvanan1990@gmail.com','0900000001','nguyenvanan','123456',GETDATE()),
(2,'NV02',N'Trần Thị Bình',0,'1992-02-02','tranthibinh1992@gmail.com','0900000002','tranthibinh','123456',GETDATE());

-- 14. khach_hang
INSERT INTO khach_hang (ten, gioi_tinh, email, so_dien_thoai, mat_khau, ngay_tao) VALUES
(N'Khách vãng lai', NULL, NULL, NULL, NULL, GETDATE()), -- id=1
(N'Nguyễn Văn Hùng', 1, 'nguyenvanhung1990@gmail.com', '0901234567', '123456', GETDATE()), -- id=2
(N'Trần Thị Lan', 0, 'tranthilan1992@gmail.com', '0912345678', '123456', GETDATE()); -- id=3

-- 15. dia_chi_khach_hang
INSERT INTO dia_chi_khach_hang (id_khach_hang, ten_nguoi_nhan, sdt_nguoi_nhan, dia_chi_cu_the, phuong_xa, quan_huyen, tinh_thanh_pho, ngay_tao) VALUES
(2, N'Nguyễn Văn Hùng', '0901234567', N'123 Lê Lợi', N'Phường 7', N'Quận Tân Bình', N'TP.HCM', GETDATE()),
(3, N'Trần Thị Lan', '0912345678', N'456 Nguyễn Trãi', N'Phường 14', N'Quận 5', N'TP.HCM', GETDATE());

-- 16. gio_hang_chi_tiet
INSERT INTO gio_hang_chi_tiet (id_khach_hang, id_san_pham_chi_tiet, so_luong, don_gia, ngay_tao) VALUES
(2,1,2,199000,GETDATE()),
(3,2,1,299000,GETDATE());


-- 17. phuong_thuc_thanh_toan
INSERT INTO phuong_thuc_thanh_toan (ten) VALUES
(N'Thanh toán khi nhận hàng'),
(N'Tiền mặt'),
(N'Chuyển khoản'),
(N'VN Pay');

-- 18. hoa_don
INSERT INTO hoa_don (id_khach_hang, id_nhan_vien, id_voucher, id_phuong_thuc_thanh_toan, ma, ten_nguoi_nhan, sdt_nguoi_nhan, dia_chi_nhan_hang, phi_van_chuyen, tong_tien_truoc_voucher, tong_tien_thanh_toan, ngay_tao) VALUES
(2,1,1,1,'HD01',N'Nguyễn Văn Hùng','0901234567',N'123 Lê Lợi, Quận Tân Bình, TP.HCM',20000,398000,348000,GETDATE()),
(3,2,1,2,'HD02',N'Trần Thị Lan','0912345678',N'456 Nguyễn Trãi, Quận 5, TP.HCM',20000,299000,249000,GETDATE());

-- 19. hoa_don_chi_tiet
INSERT INTO hoa_don_chi_tiet (id_hoa_don, id_san_pham_chi_tiet, ma, so_luong, don_gia, ngay_tao) VALUES
(1,1,'HDCT01',2,199000,GETDATE()),
(2,2,'HDCT02',1,299000,GETDATE());

