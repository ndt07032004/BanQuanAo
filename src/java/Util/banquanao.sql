-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th7 24, 2025 lúc 07:16 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `banquanao`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `carts`
--

CREATE TABLE `carts` (
  `cartID` varchar(30) NOT NULL,
  `username` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `carts`
--

INSERT INTO `carts` (`cartID`, `username`) VALUES
('GH184265', 'trung'),
('GH242069', 'tuan789'),
('GH255024', 'nam123'),
('GH562999', 'anhtuan269'),
('GH725254', 'linh456'),
('GH886332', 'tuyendz');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart_items`
--

CREATE TABLE `cart_items` (
  `cartID` varchar(30) NOT NULL,
  `productID` int(11) NOT NULL,
  `productName` varchar(30) NOT NULL,
  `size` varchar(5) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` double NOT NULL,
  `username` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `cart_items`
--

INSERT INTO `cart_items` (`cartID`, `productID`, `productName`, `size`, `quantity`, `price`, `username`) VALUES
('GH255024', 2, 'Áo thun đen basic', 'S', 3, 220000, 'nam123'),
('GH255024', 3, 'Quần Đùi nam', 'S', 1, 160000, 'nam123'),
('GH255024', 4, 'Áo Hoodie', 'S', 1, 300000, 'nam123'),
('GH184265', 1, 'Áo sơ mi trắng', 'S', 1, 320000, 'trung');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danhmucsp`
--

CREATE TABLE `danhmucsp` (
  `MaDanhMuc` int(11) NOT NULL,
  `DanhMuc` varchar(30) NOT NULL,
  `MoTa` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `danhmucsp`
--

INSERT INTO `danhmucsp` (`MaDanhMuc`, `DanhMuc`, `MoTa`) VALUES
(1, 'Áo sơ mi', 'Các loại áo sơ mi nam công sở, dự tiệc, casual.'),
(2, 'Áo thun', 'Áo thun nam phong cách trẻ trung, năng động.'),
(3, 'Quần jeans', 'Các mẫu quần jeans nam, nhiều form dáng.'),
(4, 'Áo khoác', 'Áo khoác thời trang, chống nắng, giữ ấm.'),
(5, 'Quần short', 'Quần short kaki, jeans, thể thao cho nam.');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `orderID` int(11) NOT NULL,
  `username` varchar(30) NOT NULL,
  `HoTen` varchar(30) NOT NULL,
  `SDT` int(11) NOT NULL,
  `DiaChi` varchar(100) NOT NULL,
  `paymentMethod` enum('COD','BANK','MOMO') NOT NULL,
  `note` varchar(250) NOT NULL,
  `NgayDatHang` date NOT NULL,
  `totalAmount` double NOT NULL,
  `status` enum('Chưa thanh toán','Đang giao hàng','Đã giao thành công') DEFAULT 'Chưa thanh toán'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`orderID`, `username`, `HoTen`, `SDT`, `DiaChi`, `paymentMethod`, `note`, `NgayDatHang`, `totalAmount`, `status`) VALUES
(3, 'tuan789', 'Lương Tuấn', 933445566, 'Hà nội', 'BANK', '', '2025-07-22', 440000, 'Đang giao hàng'),
(4, 'tuan789', 'Lương Tuấn', 933445566, 'Hà nội', 'COD', '', '2025-07-22', 120000, 'Đã giao thành công'),
(5, 'linh456', 'Trần Thị Linh', 933229929, 'Đà nẵng', 'MOMO', '', '2025-07-22', 300000, 'Đang giao hàng'),
(6, 'trung', 'Đoàn Quốc Trung', 987654321, 'Hà Nội', 'COD', '', '2025-07-22', 320000, 'Chưa thanh toán'),
(7, 'trung', 'Đoàn Quốc Trung', 987654321, 'Hà Nội', 'BANK', '', '2025-07-22', 300000, 'Đang giao hàng'),
(8, 'trung', 'Đoàn Quốc Trung', 987654321, 'Hà Nội', 'MOMO', '', '2025-07-22', 320000, 'Đang giao hàng'),
(9, 'admin', 'Test', 909123456, 'Hà Nội', 'BANK', '', '2025-07-23', 100000, 'Đang giao hàng'),
(10, 'admin', 'Test', 909123456, 'Hà Nội', 'MOMO', '', '2025-07-22', 150000, 'Đang giao hàng'),
(11, 'admin', 'Test', 909123456, 'Hà Nội', 'COD', '', '2025-07-21', 180000, 'Chưa thanh toán'),
(12, 'trung', 'Đoàn Quốc Trung', 998998898, 'Hà Nội', 'BANK', '', '2025-07-23', 220000, 'Đã giao thành công'),
(13, 'nam123', 'Hoàng Nam', 988877887, 'Bắc Ninh', 'COD', '', '2025-07-23', 640000, 'Chưa thanh toán'),
(14, 'nam123', 'Hoàng Nam', 988877887, 'Bắc Ninh', 'BANK', '', '2025-07-23', 660000, 'Đang giao hàng'),
(15, 'nam123', 'Hoàng Nam', 988877887, 'Bắc Ninh', 'BANK', '', '2025-07-23', 320000, 'Đang giao hàng'),
(16, 'linh456', 'Trần Hà Linh', 933229929, 'Đà nẵng', 'BANK', '', '2025-07-23', 320000, 'Đang giao hàng'),
(17, 'linh456', 'Trần Hà Linh', 933229929, 'Đà nẵng', 'COD', '', '2025-07-23', 320000, 'Chưa thanh toán'),
(18, 'tuyendz', 'Hoàng Văn Tuyên', 333412723, 'Hưng Yên', 'COD', 'Hàng đẹp thì nhận', '2025-07-24', 440000, 'Đã giao thành công'),
(19, 'anhtuan269', 'Lương Tuấn', 813868686, '38 Ngọc Hồi Hưng Yên', 'BANK', '', '2025-07-24', 1600000, 'Đang giao hàng');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_details`
--

CREATE TABLE `order_details` (
  `detailId` int(11) NOT NULL,
  `orderID` int(11) NOT NULL,
  `username` varchar(30) DEFAULT NULL,
  `productID` int(11) NOT NULL,
  `productName` varchar(30) NOT NULL,
  `size` varchar(30) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` double NOT NULL,
  `totalAmount` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_details`
--

INSERT INTO `order_details` (`detailId`, `orderID`, `username`, `productID`, `productName`, `size`, `quantity`, `price`, `totalAmount`) VALUES
(5, 3, 'tuan789', 1, 'Áo sơ mi trắng', 'S', 1, 320000, 320000),
(6, 3, 'tuan789', 6, 'Nón lưỡi trai', 'S', 1, 120000, 120000),
(7, 4, 'tuan789', 6, 'Nón lưỡi trai', 'S', 1, 120000, 120000),
(8, 5, 'linh456', 4, 'Áo Hoodie', 'S', 1, 300000, 300000),
(9, 6, 'trung', 1, 'Áo sơ mi trắng', 'S', 1, 320000, 320000),
(10, 7, 'trung', 4, 'Áo Hoodie', 'S', 1, 300000, 300000),
(11, 8, 'trung', 1, 'Áo sơ mi trắng', 'S', 1, 320000, 320000),
(12, 12, 'trung', 2, 'Áo thun đen basic', 'S', 1, 220000, 220000),
(13, 13, 'nam123', 1, 'Áo sơ mi trắng', 'M', 2, 320000, 640000),
(14, 14, 'nam123', 2, 'Áo thun đen basic', 'S', 3, 220000, 660000),
(15, 15, 'nam123', 1, 'Áo sơ mi trắng', 'S', 1, 320000, 320000),
(16, 16, 'linh456', 1, 'Áo sơ mi trắng', 'S', 1, 320000, 320000),
(17, 17, 'linh456', 1, 'Áo sơ mi trắng', 'S', 1, 320000, 320000),
(18, 18, 'tuyendz', 7, 'quần ống rộng ', 'L', 2, 220000, 440000),
(19, 19, 'anhtuan269', 3, 'Quần Đùi nam', 'XL', 10, 160000, 1600000);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `pending_email_change`
--

CREATE TABLE `pending_email_change` (
  `username` varchar(30) NOT NULL,
  `new_email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `pending_email_change`
--

INSERT INTO `pending_email_change` (`username`, `new_email`, `token`, `expires_at`) VALUES
('trung', 'trung@gmail.com', 'c8a874f6-e7bf-431b-8e96-8fefa3f440d2', '2025-07-24 17:28:05');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product`
--

CREATE TABLE `product` (
  `productID` int(11) NOT NULL,
  `productName` varchar(30) NOT NULL,
  `hinhanh` varchar(30) NOT NULL,
  `gia` int(11) NOT NULL,
  `sltrongkho` int(11) NOT NULL,
  `ngaythem` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product`
--

INSERT INTO `product` (`productID`, `productName`, `hinhanh`, `gia`, `sltrongkho`, `ngaythem`) VALUES
(1, 'Áo sơ mi trắng', 'media/somi1.jpg', 320000, 1500, '2025-07-01'),
(2, 'Áo thun đen basic', 'media/ao1.webp', 220000, 1000, '2025-07-01'),
(3, 'Quần Đùi nam', 'media/quandui1.jpg', 160000, 1000, '2025-07-01'),
(4, 'Áo Hoodie', 'media/aohoodie.jpeg', 300000, 1000, '2025-07-01'),
(5, 'Quần Jean đen', 'media/quanbo1.jpg', 450000, 1000, '2025-07-01'),
(6, 'Nón lưỡi trai', 'media/mu1.jpeg', 120000, 1000, '2025-07-01'),
(7, 'quần ống rộng ', 'media/quanbo5.jpg', 220000, 1234, '2025-07-22'),
(8, 'áo nam đi hẹn hò', 'media/aopredator.jpg', 250000, 1314, '2025-07-22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user`
--

CREATE TABLE `user` (
  `userId` int(11) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(100) NOT NULL,
  `HoTen` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `SDT` varchar(30) DEFAULT NULL,
  `DiaChi` varchar(255) DEFAULT NULL,
  `role` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `user`
--

INSERT INTO `user` (`userId`, `username`, `password`, `HoTen`, `email`, `SDT`, `DiaChi`, `role`) VALUES
(1, 'trungdoan', '$2a$10$pnGWIjbSZunSLD3QlGkkUu5ykeCDfXTOvxjghPLkB2n7hk8q8c0hq', 'Đoàn Quốc Trung', 'trunglay2k4@gmail.com', '0393664604', 'Hà Nội', 'admin'),
(2, 'linh456', '$2a$10$13zCip3abja57PJRm4BTbOOZLzCWxVwZNEq4ZKEzOLqhHjZJRjJaO', 'Trần Hà Linh', 'linh456667@gmail.com', '0933229929', 'Đà nẵng', 'user'),
(4, 'hoa111', '$2a$10$4wdWbt70TftwkKfl4s5k0OlGY0WZMKfq9iHNelJMtJy4rzD0YEnkK', 'Phạm Thị Hoa', 'hoa111@outlook.com', '0922334455', 'Huế', 'user'),
(5, 'khoa222', '$2a$10$HrpAAI4vbv0gnAeggsvf7OE/jtAA47KKjzQ1IFGKzNpONcwIlXouC', 'Lê Văn Khoa', 'khoa222@gmail.com', '0933445566', 'Cần Thơ', 'user'),
(6, 'trung', '$2a$10$xnFuZIi/HGxUtG31KqqiC.n1h/TsGi.rkgiSXnNUKMy3ucVUw4X3i', 'Đoàn Quốc Trung', 'tranbinhan14c@gmail.com', '0998998898', 'Hà Nội', 'user'),
(7, 'linhtran', '$2a$10$JGz6J01RWvdM1CG.nPOsXu7MxIhx1m040BOxYdwMnAOp/8qWiwgtq', 'tran linh', 'tranlinh@gmail.com', '0993434575', 'Hà nội', 'user'),
(8, 'nam123', '$2a$10$JMc6XWjx6s.NBKrfsorLwuvSTIbXhPOCFYdFUpY2QbJzklJ/fWp7q', 'Hoàng Nam', 'Nam1121@gmail.com', '0988877887', 'Bắc Ninh', 'user'),
(9, 'manhcuong', '$2a$10$aAC3/.QoCkheIN2GoFUvUupALL8/kW2HATQ7JK4svwjsdfFRdOZA6', 'Nguyễn Mạnh Cường', 'NMC13032003@gmail.com', '0336663366', 'Nam định', 'user'),
(10, 'manhhung', '$2a$10$E6DzP2k31etvrFCAVdXL3.eVtb4S8QEBLYJ8L9HT465jimvtRVzrO', 'Nguyễn Mạnh Hùng', 'hungmanh007@gmail.com', '0361863813', 'Hưng yên', 'user'),
(11, 'minhchau', '$2a$10$eToKPy3m/CGa0eoqHGN3n.nt6LTykW5/MfNGDjvHHMwMGsHe/6Fi6', 'Nguyễn Minh Châu', 'minhchau3241@gmail.com', '0334565566', 'HCM', 'user'),
(12, 'ngbao', '$2a$10$ZYk2zN6ynuX1FH.dTn3TAu3vL3SaxdHbqXdh/c3pfw9MtRMcwV/B6', 'Nguyễn Gia Bảo', 'giabao223@gmail.com', '0342421346', 'Điện Biên', 'user'),
(13, 'tuyendz', '$2a$10$u4IExf3BDYIihglDGFai4OimtmtpSfA90FxuVFud24qAAp4nCxcYW', 'Hoàng Văn Tuyên', 'tuyendencay@gmail.com', '0333412723', 'Hưng Yên', 'user'),
(14, 'anhtuan269', '$2a$10$CBqPMXa3eOEFAYgMdzHkKu5tQ9RmnDfiThSVU8ag8odN3/MHwwdwW', 'Lương Tuấn', 'tuan56789@yahoo.com', '0813868686', '38 Ngọc Hồi Thanh Trì Hà Nội', 'user');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`cartID`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`orderID`);

--
-- Chỉ mục cho bảng `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`detailId`);

--
-- Chỉ mục cho bảng `pending_email_change`
--
ALTER TABLE `pending_email_change`
  ADD PRIMARY KEY (`username`);

--
-- Chỉ mục cho bảng `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`productID`);

--
-- Chỉ mục cho bảng `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`userId`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `orderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT cho bảng `order_details`
--
ALTER TABLE `order_details`
  MODIFY `detailId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT cho bảng `product`
--
ALTER TABLE `product`
  MODIFY `productID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `user`
--
ALTER TABLE `user`
  MODIFY `userId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
