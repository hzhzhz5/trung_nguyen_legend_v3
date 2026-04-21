-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th4 13, 2026 lúc 06:05 PM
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
-- Cơ sở dữ liệu: `trung_nguyen_legend_db`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `alembic_version`
--

CREATE TABLE `alembic_version` (
  `version_num` varchar(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `alembic_version`
--

INSERT INTO `alembic_version` (`version_num`) VALUES
('95363522d273');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cafe_tables`
--

CREATE TABLE `cafe_tables` (
  `table_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL,
  `table_code` varchar(20) NOT NULL,
  `capacity` int(11) NOT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `cafe_tables`
--

INSERT INTO `cafe_tables` (`table_id`, `store_id`, `table_code`, `capacity`, `status`) VALUES
(1, 1, 'B001', 5, 'empty'),
(2, 1, 'B002', 5, 'occupied'),
(3, 1, 'B003', 5, 'occupied'),
(4, 1, 'B004', 5, 'occupied'),
(5, 1, 'B005', 5, 'empty'),
(6, 1, 'B006', 10, 'occupied'),
(7, 1, 'B007', 10, 'occupied'),
(8, 1, 'B008', 10, 'occupied'),
(9, 1, 'B009', 10, 'occupied'),
(12, 1, 'B010', 7, 'empty'),
(13, 2, 'B010', 5, 'occupied'),
(14, 2, 'B011', 10, 'empty');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `description`, `status`) VALUES
(1, 'cà phê', 'nhiều loại cà phê trong này', 'active'),
(2, 'trà', 'các loại trà', 'active'),
(3, 'kem', 'kem lạnh thấu chân răng', 'active');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `employees`
--

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL,
  `employee_code` varchar(20) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `hire_date` date DEFAULT NULL,
  `store_id` int(11) NOT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `employees`
--

INSERT INTO `employees` (`employee_id`, `employee_code`, `full_name`, `gender`, `date_of_birth`, `phone`, `email`, `address`, `hire_date`, `store_id`, `status`) VALUES
(1, 'NVQL001', 'Nguyễn Văn Quản Lý', 'Nam', '1995-05-10', '0900000001', 'manager@example.com', 'Hà Nội', '2024-01-10', 1, 'active'),
(2, 'NV001', 'Trần Thị Nhân Viên', 'Nữ', '2000-08-20', '0900000002', 'staff@example.com', 'Hà Nội', '2024-02-01', 1, 'active'),
(3, 'NV003', 'Tuệ', 'Nam', NULL, '0936363636', 'tue123@tmp.com', 'Hà Đông', NULL, 1, 'active'),
(4, 'NV004', 'Tttue', 'Nam', NULL, '0987654321', 'trantritue190305@gmail.com', 'admin', NULL, 1, 'active'),
(5, 'NV005', 'Thành', 'Nam', NULL, NULL, NULL, NULL, NULL, 2, 'active'),
(6, 'NV006', 'Hoàng Minh Hiếu', 'Nam', '2005-05-10', '0987654321', 'thichanrau@gmail.com', 'Hà Đông', '2026-01-20', 2, 'active');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ingredients`
--

CREATE TABLE `ingredients` (
  `ingredient_id` int(11) NOT NULL,
  `ingredient_code` varchar(20) NOT NULL,
  `ingredient_name` varchar(100) NOT NULL,
  `unit` varchar(20) NOT NULL,
  `min_stock_level` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `ingredients`
--

INSERT INTO `ingredients` (`ingredient_id`, `ingredient_code`, `ingredient_name`, `unit`, `min_stock_level`, `status`) VALUES
(1, 'NL0001', 'Cà phê', 'kg', 10.00, 'active'),
(2, 'NL0002', 'Bánh', 'gói', 20.00, 'active');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `inventory_transactions`
--

CREATE TABLE `inventory_transactions` (
  `transaction_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL,
  `ingredient_id` int(11) NOT NULL,
  `transaction_type` varchar(20) NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `reference_type` varchar(30) DEFAULT NULL,
  `reference_id` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `note` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `inventory_transactions`
--

INSERT INTO `inventory_transactions` (`transaction_id`, `store_id`, `ingredient_id`, `transaction_type`, `quantity`, `reference_type`, `reference_id`, `created_by`, `created_at`, `note`) VALUES
(1, 1, 1, 'IN', 10.00, 'PURCHASE_ORDER', 2, NULL, '2026-04-11 20:55:04', 'Nhập kho từ phiếu POD4E506CA'),
(2, 1, 2, 'IN', 20.00, 'PURCHASE_ORDER', 3, NULL, '2026-04-11 22:21:54', 'Nhập kho từ phiếu PO16B5E82D'),
(3, 1, 2, 'IN', 30.00, 'PURCHASE_ORDER', 3, NULL, '2026-04-11 22:21:54', 'Nhập kho từ phiếu PO16B5E82D'),
(4, 1, 2, 'IN', 1.00, 'PURCHASE_ORDER', 3, NULL, '2026-04-11 22:21:54', 'Nhập kho từ phiếu PO16B5E82D');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `order_code` varchar(20) NOT NULL,
  `store_id` int(11) NOT NULL,
  `table_id` int(11) DEFAULT NULL,
  `employee_id` int(11) NOT NULL,
  `order_type` varchar(20) NOT NULL DEFAULT 'dine_in',
  `customer_name` varchar(100) DEFAULT NULL,
  `customer_phone` varchar(20) DEFAULT NULL,
  `delivery_address` varchar(255) DEFAULT NULL,
  `order_time` datetime DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `shipping_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  `cleared_at` datetime DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`order_id`, `order_code`, `store_id`, `table_id`, `employee_id`, `order_type`, `customer_name`, `customer_phone`, `delivery_address`, `order_time`, `status`, `subtotal`, `shipping_fee`, `total_amount`, `payment_method`, `cleared_at`, `note`) VALUES
(1, 'ORD9FB320B1', 1, 1, 2, 'dine_in', NULL, NULL, NULL, '2026-04-10 23:11:28', 'cleared', 0.00, 0.00, 10.00, 'cash', '2026-04-11 00:35:43', 'ko được 6 ngườ'),
(2, 'ORD2ECDD850', 1, 1, 2, 'dine_in', NULL, NULL, NULL, '2026-04-11 06:40:03', 'cleared', 40.00, 0.00, 40.00, 'cash', '2026-04-11 03:05:21', 'ít đá ít đường'),
(3, 'ORDE3C4B9AF', 1, NULL, 2, 'takeaway', 'kakashi', '0987', NULL, '2026-04-11 07:32:33', 'paid', 10.00, 0.00, 10.00, 'cash', NULL, 'ít đá ít đường'),
(4, 'ORDC14CE9AD', 1, 1, 2, 'dine_in', NULL, NULL, NULL, '2026-04-11 07:41:01', 'cleared', 20010.00, 0.00, 20010.00, 'card', '2026-04-11 01:03:42', 'ít đá ít đường'),
(5, 'ORD22560C44', 1, 2, 1, 'dine_in', NULL, NULL, NULL, '2026-04-11 08:35:56', 'cleared', 10.00, 0.00, 10.00, 'cash', '2026-04-11 01:36:49', 'ít đá ít đường'),
(6, 'ORDA813B768', 1, 2, 2, 'dine_in', NULL, NULL, NULL, '2026-04-11 08:37:09', 'cleared', 10.00, 0.00, 10.00, 'cash', '2026-04-11 03:05:20', NULL),
(7, 'ORDC9804ACE', 1, 1, 1, 'dine_in', NULL, NULL, NULL, '2026-04-11 08:41:05', 'cleared', 20010.00, 0.00, 20010.00, 'cash', '2026-04-11 03:05:20', NULL),
(8, 'ORD76764ABE', 1, 2, 2, 'dine_in', NULL, NULL, NULL, '2026-04-11 08:54:44', 'cleared', 10.00, 0.00, 10.00, 'cash', '2026-04-11 01:54:57', 'ko được 6 ngườ'),
(9, 'ORDFD0BCC89', 1, 2, 2, 'dine_in', NULL, NULL, NULL, '2026-04-11 08:57:33', 'cleared', 10.00, 0.00, 10.00, 'cash', '2026-04-11 03:05:19', NULL),
(10, 'ORD4510079B', 1, 3, 2, 'dine_in', NULL, NULL, NULL, '2026-04-11 09:01:48', 'pending', 10.00, 0.00, 10.00, NULL, NULL, NULL),
(11, 'ORD058A8019', 1, 4, 1, 'dine_in', NULL, NULL, NULL, '2026-04-11 09:05:59', 'pending', 10.00, 0.00, 10.00, NULL, NULL, NULL),
(12, 'ORD5FE9534D', 1, 5, 2, 'dine_in', NULL, NULL, NULL, '2026-04-11 09:29:55', 'pending', 10.00, 0.00, 10.00, NULL, NULL, NULL),
(13, 'ORD4CDF04DF', 1, 6, 2, 'dine_in', NULL, NULL, NULL, '2026-04-11 09:34:46', 'paid', 104010.00, 0.00, 104010.00, 'cash', NULL, NULL),
(14, 'ORDEB76F4EE', 1, 7, 2, 'dine_in', NULL, NULL, NULL, '2026-04-11 09:39:24', 'cleared', 10.00, 0.00, 10.00, 'cash', '2026-04-11 03:05:17', NULL),
(15, 'ORD8F6F76A4', 1, 9, 1, 'dine_in', NULL, NULL, NULL, '2026-04-11 22:34:15', 'paid', 2000000.00, 0.00, 2000000.00, 'cash', NULL, NULL),
(16, 'ORDAFAB66FC', 1, 2, 2, 'dine_in', NULL, NULL, NULL, '2026-04-12 17:05:37', 'paid', 80000.00, 0.00, 80000.00, 'cash', NULL, NULL),
(17, 'ORDC97AE904', 1, 7, 2, 'dine_in', NULL, NULL, NULL, '2026-04-12 17:05:57', 'paid', 84000.00, 0.00, 84000.00, 'card', NULL, NULL),
(18, 'ORD33F6C557', 1, 8, 1, 'dine_in', NULL, NULL, NULL, '2026-04-13 22:52:02', 'paid', 70000.00, 0.00, 70000.00, 'cash', NULL, NULL),
(19, 'ORD11067BF2', 2, NULL, 6, 'takeaway', 'abc', '38018301', NULL, '2026-04-13 22:55:54', 'pending', 40000.00, 0.00, 40000.00, NULL, NULL, 'ít đá'),
(20, 'ORDAB5182CA', 2, 13, 6, 'dine_in', NULL, NULL, NULL, '2026-04-13 22:57:00', 'paid', 96000.00, 0.00, 96000.00, 'cash', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL,
  `note` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `product_id`, `quantity`, `unit_price`, `line_total`, `note`) VALUES
(1, 1, 1, 1, 10.00, 10.00, 'ít đá ít đường'),
(2, 2, 1, 1, 10.00, 10.00, NULL),
(3, 2, 1, 3, 10.00, 30.00, NULL),
(4, 4, 1, 1, 10.00, 10.00, 'ít đá ít đường'),
(5, 4, 2, 1, 20000.00, 20000.00, 'ít đá ít đường'),
(6, 5, 1, 1, 10.00, 10.00, NULL),
(7, 7, 1, 1, 10.00, 10.00, NULL),
(8, 7, 2, 1, 20000.00, 20000.00, NULL),
(9, 8, 1, 1, 10.00, 10.00, NULL),
(10, 9, 1, 1, 10.00, 10.00, NULL),
(11, 6, 1, 1, 10.00, 10.00, NULL),
(12, 3, 1, 1, 10.00, 10.00, 'ít đá ít đường'),
(13, 10, 1, 1, 10.00, 10.00, NULL),
(14, 11, 1, 1, 10.00, 10.00, NULL),
(15, 12, 1, 1, 10.00, 10.00, NULL),
(17, 13, 1, 1, 10.00, 10.00, NULL),
(18, 13, 2, 2, 20000.00, 40000.00, NULL),
(19, 14, 1, 1, 10.00, 10.00, NULL),
(20, 13, 66, 1, 32000.00, 32000.00, NULL),
(21, 13, 29, 1, 32000.00, 32000.00, NULL),
(22, 15, 9, 50, 40000.00, 2000000.00, NULL),
(23, 16, 9, 2, 40000.00, 80000.00, NULL),
(24, 17, 76, 3, 28000.00, 84000.00, NULL),
(25, 18, 33, 2, 35000.00, 70000.00, NULL),
(26, 19, 9, 1, 40000.00, 40000.00, NULL),
(27, 20, 77, 3, 32000.00, 96000.00, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_code` varchar(20) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `category_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity_in_stock` int(11) NOT NULL DEFAULT 0,
  `description` varchar(255) DEFAULT NULL,
  `image_url` longtext DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`product_id`, `product_code`, `product_name`, `category_id`, `price`, `quantity_in_stock`, `description`, `image_url`, `status`) VALUES
(1, '0001', 'cà phê sữa', 1, 10.00, 8, 'cà phê nâu sữa nhiều đá', 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=800&q=80', 'available'),
(2, '0002', 'matcha', 2, 20000.00, 11, 'match latte đá say', 'https://images.unsplash.com/photo-1515823064-d6e0c04616a7?auto=format&fit=crop&w=800&q=80', 'available'),
(3, '0003', 'trà đào', 2, 40000.00, 0, 'trà đào tươi mát', 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=800&q=80', 'available'),
(8, 'CF005', 'Latte', 1, 45000.00, 50, 'Latte sữa mịn', 'https://images.unsplash.com/photo-1561047029-3000c68339ca?auto=format&fit=crop&w=800&q=80', 'available'),
(9, 'CF006', 'Americano', 1, 40000.00, 0, 'Americano đậm vị', 'https://images.unsplash.com/photo-1551030173-122aabc4489c?auto=format&fit=crop&w=800&q=80', 'available'),
(10, 'CF007', 'Mocha', 1, 48000.00, 50, 'Mocha chocolate', 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=800&q=80', 'available'),
(11, 'CF008', 'Espresso', 1, 35000.00, 50, 'Espresso nguyên chất', 'https://images.unsplash.com/photo-1511920170033-f8396924c348?auto=format&fit=crop&w=800&q=80', 'available'),
(12, 'CF009', 'Cold Brew', 1, 42000.00, 50, 'Cold brew mát lạnh', 'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?auto=format&fit=crop&w=800&q=80', 'available'),
(13, 'CF010', 'Caramel Macchiato', 1, 50000.00, 50, 'Macchiato caramel', 'https://images.unsplash.com/photo-1534778101976-62847782c213?auto=format&fit=crop&w=800&q=80', 'available'),
(14, 'TR001', 'Trà đào', 2, 40000.00, 50, 'Trà đào thanh mát', 'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=800&q=80', 'available'),
(17, 'TR004', 'Trà vải', 2, 38000.00, 50, 'Trà vải ngọt dịu', 'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?auto=format&fit=crop&w=800&q=80', 'available'),
(18, 'TR005', 'Trà tắc', 2, 28000.00, 50, 'Trà tắc chua nhẹ', 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=800&q=80', 'available'),
(19, 'TR006', 'Trà sữa truyền thống', 2, 35000.00, 50, 'Trà sữa vị truyền thống', 'https://images.unsplash.com/photo-1558857563-c0c6ee5cfb01?auto=format&fit=crop&w=800&q=80', 'available'),
(21, 'TR008', 'Trà sữa khoai môn', 2, 42000.00, 50, 'Trà sữa khoai môn', 'https://images.unsplash.com/photo-1525385133512-2f3bdd039054?auto=format&fit=crop&w=800&q=80', 'available'),
(22, 'TR009', 'Trà nhài', 2, 30000.00, 50, 'Trà nhài thanh hương', 'https://images.unsplash.com/photo-1594631661960-7f1d04d9cf06?auto=format&fit=crop&w=800&q=80', 'available'),
(23, 'TR010', 'Hồng trà sữa', 2, 39000.00, 50, 'Hồng trà sữa đậm vị', 'https://images.unsplash.com/photo-1576092768241-dec231879fc3?auto=format&fit=crop&w=800&q=80', 'available'),
(25, 'KM002', 'Kem socola', 3, 28000.00, 50, 'Kem socola đậm vị', 'https://images.unsplash.com/photo-1570197788417-0e82375c9371?auto=format&fit=crop&w=800&q=80', 'available'),
(26, 'KM003', 'Kem dâu', 3, 28000.00, 50, 'Kem dâu ngọt nhẹ', 'https://images.unsplash.com/photo-1497034825429-c343d7c6a68f?auto=format&fit=crop&w=800&q=80', 'available'),
(29, 'KM006', 'Kem cookie', 3, 32000.00, 49, 'Kem bánh quy', 'https://images.unsplash.com/photo-1501443762994-82bd5dace89a?auto=format&fit=crop&w=800&q=80', 'available'),
(30, 'KM007', 'Kem bạc hà', 3, 30000.00, 50, 'Kem bạc hà mát lạnh', 'https://images.unsplash.com/photo-1629385701021-fcd568a74348?auto=format&fit=crop&w=800&q=80', 'available'),
(31, 'KM008', 'Kem caramel', 3, 32000.00, 50, 'Kem caramel ngọt dịu', 'https://images.unsplash.com/photo-1579954115563-e72bf1381629?auto=format&fit=crop&w=800&q=80', 'available'),
(32, 'KM009', 'Kem cà phê', 3, 32000.00, 50, 'Kem vị cà phê', 'https://images.unsplash.com/photo-1464306076886-da185f6a9d05?auto=format&fit=crop&w=800&q=80', 'available'),
(33, 'KM010', 'Kem sầu riêng', 3, 35000.00, 50, 'Kem sầu riêng béo thơm', 'https://images.unsplash.com/photo-1516559828984-fb3b99548b21?auto=format&fit=crop&w=800&q=80', 'available'),
(64, 'NCF001', 'Cà phê đen', 1, 25000.00, 50, 'Cà phê đen truyền thống', 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=800&q=80', 'available'),
(65, 'NCF002', 'Cà phê sữa', 1, 30000.00, 50, 'Cà phê sữa đá', 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=800&q=80', 'available'),
(66, 'NCF003', 'Bạc xỉu', 1, 32000.00, 49, 'Bạc xỉu ngọt nhẹ', 'https://images.unsplash.com/photo-1517701604599-bb29b565090c?auto=format&fit=crop&w=800&q=80', 'available'),
(67, 'NCF004', 'Cappuccino', 1, 45000.00, 50, 'Cappuccino nóng', 'https://images.unsplash.com/photo-1572442388796-11668a67e53d?auto=format&fit=crop&w=800&q=80', 'available'),
(68, 'NCF005', 'Latte', 1, 45000.00, 50, 'Latte sữa mịn', 'https://images.unsplash.com/photo-1561047029-3000c68339ca?auto=format&fit=crop&w=800&q=80', 'available'),
(70, 'NTR002', 'Trà đào cam sả', 2, 45000.00, 50, 'Trà đào cam sả thơm', 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?auto=format&fit=crop&w=800&q=80', 'available'),
(71, 'NTR003', 'Trà chanh', 2, 25000.00, 50, 'Trà chanh giải khát', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&w=800&q=80', 'available'),
(73, 'NTR005', 'Trà sữa matcha', 2, 42000.00, 50, 'Trà sữa matcha', 'https://images.unsplash.com/photo-1515823064-d6e0c04616a7?auto=format&fit=crop&w=800&q=80', 'available'),
(74, 'NKM001', 'Kem vani', 3, 25000.00, 50, 'Kem vani mát lạnh', 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?auto=format&fit=crop&w=800&q=80', 'available'),
(75, 'NKM002', 'Kem socola', 3, 28000.00, 50, 'Kem socola đậm vị', 'https://images.unsplash.com/photo-1570197788417-0e82375c9371?auto=format&fit=crop&w=800&q=80', 'available'),
(76, 'NKM003', 'Kem dâu', 3, 28000.00, 50, 'Kem dâu ngọt nhẹ', 'https://images.unsplash.com/photo-1497034825429-c343d7c6a68f?auto=format&fit=crop&w=800&q=80', 'available'),
(77, 'NKM004', 'Kem matcha', 3, 32000.00, 50, 'Kem matcha thơm ngon', 'https://images.unsplash.com/photo-1511911063855-2bf39afa5b2e?auto=format&fit=crop&w=800&q=80', 'available'),
(78, 'NKM005', 'Kem xoài', 3, 30000.00, 50, 'Kem xoài nhiệt đới', 'https://images.unsplash.com/photo-1488900128323-21503983a07e?auto=format&fit=crop&w=800&q=80', 'available');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `purchase_orders`
--

CREATE TABLE `purchase_orders` (
  `purchase_order_id` int(11) NOT NULL,
  `purchase_order_code` varchar(20) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL,
  `created_by` int(11) DEFAULT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `purchase_orders`
--

INSERT INTO `purchase_orders` (`purchase_order_id`, `purchase_order_code`, `supplier_id`, `store_id`, `created_by`, `order_date`, `status`, `total_amount`, `note`) VALUES
(1, 'POC66C18D3', 1, 1, 1, '2026-04-10 23:20:44', 'draft', 0.00, 'ít đá ít đường'),
(2, 'POD4E506CA', 1, 1, NULL, '2026-04-11 20:54:36', 'completed', 2000000.00, NULL),
(3, 'PO16B5E82D', 2, 1, NULL, '2026-04-11 22:20:27', 'completed', 1400000.00, NULL),
(4, 'PO283D42F3', 1, 1, NULL, '2026-04-11 22:38:32', 'draft', 0.00, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `purchase_order_items`
--

CREATE TABLE `purchase_order_items` (
  `purchase_order_item_id` int(11) NOT NULL,
  `purchase_order_id` int(11) NOT NULL,
  `ingredient_id` int(11) NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL,
  `note` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `purchase_order_items`
--

INSERT INTO `purchase_order_items` (`purchase_order_item_id`, `purchase_order_id`, `ingredient_id`, `quantity`, `unit_price`, `line_total`, `note`) VALUES
(1, 2, 1, 10.00, 200000.00, 2000000.00, NULL),
(3, 3, 2, 20.00, 50000.00, 1000000.00, NULL),
(4, 3, 2, 30.00, 10000.00, 300000.00, NULL),
(5, 3, 2, 1.00, 100000.00, 100000.00, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`, `description`) VALUES
(1, 'ADMIN', 'Quản trị toàn hệ thống'),
(2, 'MANAGER', 'Quản lý cửa hàng'),
(3, 'STAFF', 'Nhân viên');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `stores`
--

CREATE TABLE `stores` (
  `store_id` int(11) NOT NULL,
  `store_code` varchar(20) NOT NULL,
  `store_name` varchar(100) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `open_time` time DEFAULT NULL,
  `close_time` time DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `stores`
--

INSERT INTO `stores` (`store_id`, `store_code`, `store_name`, `address`, `phone`, `open_time`, `close_time`, `status`) VALUES
(1, 'CH001', 'Trung Nguyên Legend Cầu Giấy', '123 Cầu Giấy, Hà Nội', '0900000000', '07:00:00', '22:00:00', 'active'),
(2, 'CH002', 'Trung Nguyên Legend Hà Đông', '123 Hà Đông', '0987654321', '07:00:00', '10:50:00', 'active');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `store_inventory`
--

CREATE TABLE `store_inventory` (
  `inventory_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL,
  `ingredient_id` int(11) NOT NULL,
  `quantity_on_hand` decimal(10,2) NOT NULL,
  `last_updated` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `store_inventory`
--

INSERT INTO `store_inventory` (`inventory_id`, `store_id`, `ingredient_id`, `quantity_on_hand`, `last_updated`) VALUES
(1, 1, 1, 10.00, '2026-04-11 20:55:04'),
(2, 1, 2, 51.00, '2026-04-11 22:21:54');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `suppliers`
--

CREATE TABLE `suppliers` (
  `supplier_id` int(11) NOT NULL,
  `supplier_code` varchar(20) NOT NULL,
  `supplier_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `suppliers`
--

INSERT INTO `suppliers` (`supplier_id`, `supplier_code`, `supplier_name`, `phone`, `email`, `address`, `status`) VALUES
(1, 'nc1', 'trườg', '888888', 'bo_biet30@sodobe.com', 'ba vì', 'active'),
(2, 'NCC002', 'Hiếu', '09363636', 'tue123@tmp.com', NULL, 'active');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_accounts`
--

CREATE TABLE `user_accounts` (
  `account_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role_id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `user_accounts`
--

INSERT INTO `user_accounts` (`account_id`, `username`, `password_hash`, `role_id`, `employee_id`, `status`, `created_at`) VALUES
(1, 'admin', 'pbkdf2:sha256:600000$yT8kcwEpEUIfTPSU$8f5b8a39d60361c03463ae8cb432b327b7b29349521af2015ad6522c2f9a4968', 1, NULL, 'active', '2026-04-10 23:00:59'),
(2, 'manager', 'pbkdf2:sha256:600000$n4bNYTHma9nykBn9$ab69e2ced655674935a565969400ffcb02d5a9dfc22509b8daed4a06cd0b7b45', 2, 1, 'active', '2026-04-10 23:00:59'),
(3, 'staff', 'pbkdf2:sha256:600000$2y3cxYhhC1GhcPKR$cb1447ba1e8bc64a72d7eedaa4667b83c585e154935ceeb8a3d36775403bde01', 3, 2, 'active', '2026-04-10 23:00:59'),
(4, 'tuetest', 'pbkdf2:sha256:600000$VUfzBA880jH15dV5$29dfb8daf4764aa4b4780af311bbbb0e09db0ea0251a603375d902c682b0d7d5', 3, 3, 'active', '2026-04-11 15:01:20'),
(5, 'tttue', 'pbkdf2:sha256:600000$oUh6SDdUdwIAvQgx$532f8d6a8817c391b678a342f347d477b59abe5d1c954cd9500cb27b97f7ade1', 3, 4, 'active', '2026-04-11 22:37:40'),
(6, 'thanh', 'pbkdf2:sha256:600000$RwhOqUnjZUMARZ0R$552ca4f71f9495b64324c3679daa5e707c5863499b52f059aae68af107edae38', 2, 5, 'active', '2026-04-11 23:18:03'),
(7, 'hieu123', 'pbkdf2:sha256:600000$oZ2nAUrPBMcIHTtA$5be3a690b92f1ea65cb393562b564f6f65dd4ab3d43359fa97d434ae808a0a53', 3, 6, 'active', '2026-04-13 22:54:57');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `alembic_version`
--
ALTER TABLE `alembic_version`
  ADD PRIMARY KEY (`version_num`);

--
-- Chỉ mục cho bảng `cafe_tables`
--
ALTER TABLE `cafe_tables`
  ADD PRIMARY KEY (`table_id`),
  ADD UNIQUE KEY `uq_store_table_code` (`store_id`,`table_code`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Chỉ mục cho bảng `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `employee_code` (`employee_code`),
  ADD KEY `store_id` (`store_id`);

--
-- Chỉ mục cho bảng `ingredients`
--
ALTER TABLE `ingredients`
  ADD PRIMARY KEY (`ingredient_id`),
  ADD UNIQUE KEY `ingredient_code` (`ingredient_code`);

--
-- Chỉ mục cho bảng `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `ingredient_id` (`ingredient_id`),
  ADD KEY `store_id` (`store_id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD UNIQUE KEY `order_code` (`order_code`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `store_id` (`store_id`),
  ADD KEY `table_id` (`table_id`);

--
-- Chỉ mục cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD UNIQUE KEY `product_code` (`product_code`),
  ADD KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`purchase_order_id`),
  ADD UNIQUE KEY `purchase_order_code` (`purchase_order_code`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `store_id` (`store_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Chỉ mục cho bảng `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD PRIMARY KEY (`purchase_order_item_id`),
  ADD KEY `ingredient_id` (`ingredient_id`),
  ADD KEY `purchase_order_id` (`purchase_order_id`);

--
-- Chỉ mục cho bảng `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Chỉ mục cho bảng `stores`
--
ALTER TABLE `stores`
  ADD PRIMARY KEY (`store_id`),
  ADD UNIQUE KEY `store_code` (`store_code`);

--
-- Chỉ mục cho bảng `store_inventory`
--
ALTER TABLE `store_inventory`
  ADD PRIMARY KEY (`inventory_id`),
  ADD UNIQUE KEY `uq_store_ingredient_inventory` (`store_id`,`ingredient_id`),
  ADD KEY `ingredient_id` (`ingredient_id`);

--
-- Chỉ mục cho bảng `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`supplier_id`),
  ADD UNIQUE KEY `supplier_code` (`supplier_code`);

--
-- Chỉ mục cho bảng `user_accounts`
--
ALTER TABLE `user_accounts`
  ADD PRIMARY KEY (`account_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `employee_id` (`employee_id`),
  ADD KEY `role_id` (`role_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `cafe_tables`
--
ALTER TABLE `cafe_tables`
  MODIFY `table_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `ingredients`
--
ALTER TABLE `ingredients`
  MODIFY `ingredient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT cho bảng `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT cho bảng `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `purchase_order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  MODIFY `purchase_order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `stores`
--
ALTER TABLE `stores`
  MODIFY `store_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `store_inventory`
--
ALTER TABLE `store_inventory`
  MODIFY `inventory_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `supplier_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `user_accounts`
--
ALTER TABLE `user_accounts`
  MODIFY `account_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `cafe_tables`
--
ALTER TABLE `cafe_tables`
  ADD CONSTRAINT `cafe_tables_ibfk_1` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`);

--
-- Các ràng buộc cho bảng `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`);

--
-- Các ràng buộc cho bảng `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  ADD CONSTRAINT `inventory_transactions_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `employees` (`employee_id`),
  ADD CONSTRAINT `inventory_transactions_ibfk_2` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`ingredient_id`),
  ADD CONSTRAINT `inventory_transactions_ibfk_3` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`),
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`table_id`) REFERENCES `cafe_tables` (`table_id`);

--
-- Các ràng buộc cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);

--
-- Các ràng buộc cho bảng `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `employees` (`employee_id`),
  ADD CONSTRAINT `purchase_orders_ibfk_2` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`),
  ADD CONSTRAINT `purchase_orders_ibfk_3` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`);

--
-- Các ràng buộc cho bảng `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD CONSTRAINT `purchase_order_items_ibfk_1` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`ingredient_id`),
  ADD CONSTRAINT `purchase_order_items_ibfk_2` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`purchase_order_id`);

--
-- Các ràng buộc cho bảng `store_inventory`
--
ALTER TABLE `store_inventory`
  ADD CONSTRAINT `store_inventory_ibfk_1` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`ingredient_id`),
  ADD CONSTRAINT `store_inventory_ibfk_2` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`);

--
-- Các ràng buộc cho bảng `user_accounts`
--
ALTER TABLE `user_accounts`
  ADD CONSTRAINT `user_accounts_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`),
  ADD CONSTRAINT `user_accounts_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
