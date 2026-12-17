-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1:3307
-- Thời gian đã tạo: Th12 17, 2026 lúc 01:46 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `boarding_house`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `contracts`
--

CREATE TABLE `contracts` (
  `id` int(10) UNSIGNED NOT NULL,
  `room_id` int(10) UNSIGNED NOT NULL,
  `tenant_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `monthly_rent` decimal(12,2) NOT NULL DEFAULT 0.00,
  `billing_cycle` enum('monthly','quarterly') NOT NULL DEFAULT 'monthly',
  `deposit` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` enum('active','expired','terminated') NOT NULL DEFAULT 'active',
  `note` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `contracts`
--

INSERT INTO `contracts` (`id`, `room_id`, `tenant_id`, `user_id`, `start_date`, `end_date`, `monthly_rent`, `billing_cycle`, `deposit`, `status`, `note`, `created_at`, `updated_at`) VALUES
(4, 1, 1, 1, '2026-10-24', '2026-11-23', 2500000.00, 'monthly', 500000.00, 'expired', NULL, '2026-10-24 12:58:49', '2026-12-17 00:27:38'),
(8, 1, 2, 1, '2026-11-01', '2026-11-30', 2500000.00, 'monthly', 500000.00, 'expired', 'Hợp đồng mẫu phòng 101', '2026-11-04 08:38:05', '2026-12-17 00:27:38'),
(9, 2, 3, 1, '2026-10-15', '2026-11-14', 2800000.00, 'monthly', 500000.00, 'expired', 'Đã nhận đủ tiền cọc', '2026-11-04 08:38:05', '2026-11-20 05:18:05'),
(10, 4, 4, 1, '2026-09-01', '2026-11-30', 3200000.00, 'quarterly', 500000.00, 'expired', 'Hợp đồng gia đình ba người', '2026-11-04 08:38:05', '2026-12-17 00:27:38'),
(11, 6, 5, 1, '2026-10-01', '2026-12-31', 2600000.00, 'quarterly', 500000.00, 'active', NULL, '2026-11-04 08:38:05', '2026-11-04 11:13:00'),
(12, 7, 6, 1, '2026-10-20', '2026-11-19', 2900000.00, 'monthly', 500000.00, 'expired', 'Thanh toán tiền phòng đầu kỳ', '2026-11-04 08:38:05', '2026-11-20 05:18:05');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `invoices`
--

CREATE TABLE `invoices` (
  `id` int(10) UNSIGNED NOT NULL,
  `contract_id` int(10) UNSIGNED NOT NULL,
  `room_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `invoice_type` enum('rent','utility') NOT NULL,
  `billing_month` date NOT NULL,
  `period_start` date DEFAULT NULL,
  `period_end` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `room_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `electricity_fee` decimal(12,2) NOT NULL DEFAULT 0.00,
  `electricity_previous_reading` decimal(12,3) DEFAULT NULL,
  `electricity_current_reading` decimal(12,3) DEFAULT NULL,
  `electricity_unit_price` decimal(12,2) DEFAULT NULL,
  `water_fee` decimal(12,2) NOT NULL DEFAULT 0.00,
  `water_previous_reading` decimal(12,3) DEFAULT NULL,
  `water_current_reading` decimal(12,3) DEFAULT NULL,
  `water_unit_price` decimal(12,2) DEFAULT NULL,
  `wifi_fee` decimal(12,2) NOT NULL DEFAULT 0.00,
  `other_fee` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` enum('unpaid','paid') NOT NULL DEFAULT 'unpaid',
  `paid_at` datetime DEFAULT NULL,
  `sepay_transaction_id` char(36) DEFAULT NULL,
  `merged_into_invoice_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `invoices`
--

INSERT INTO `invoices` (`id`, `contract_id`, `room_id`, `user_id`, `invoice_type`, `billing_month`, `period_start`, `period_end`, `due_date`, `room_price`, `electricity_fee`, `electricity_previous_reading`, `electricity_current_reading`, `electricity_unit_price`, `water_fee`, `water_previous_reading`, `water_current_reading`, `water_unit_price`, `wifi_fee`, `other_fee`, `total_amount`, `status`, `paid_at`, `sepay_transaction_id`, `merged_into_invoice_id`, `created_at`, `updated_at`) VALUES
(4, 4, 1, 1, 'rent', '2026-10-24', '2026-10-24', '2026-11-23', '2026-10-24', 2500000.00, 0.00, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, 0.00, 0.00, 2500000.00, 'unpaid', NULL, NULL, NULL, '2026-10-24 12:58:49', '2026-11-04 13:27:01'),
(6, 4, 1, 1, 'utility', '2026-11-01', '2026-11-01', '2026-11-23', '2026-12-05', 0.00, 200000.00, NULL, NULL, NULL, 100000.00, NULL, NULL, NULL, 200000.00, 0.00, 500000.00, 'paid', '2026-11-04 19:25:00', 'e9957381-d84a-11f1-8895-0afffe87053b', NULL, '2026-11-01 09:54:01', '2026-11-04 13:27:01'),
(7, 4, 1, 1, 'utility', '2026-10-01', '2026-10-24', '2026-10-31', '2026-11-05', 0.00, 10000.00, NULL, NULL, NULL, 10000.00, NULL, NULL, NULL, 0.00, 0.00, 20000.00, 'paid', '2026-11-04 22:34:00', '3e2ae616-d865-11f1-8895-0afffe87053b', NULL, '2026-11-02 13:00:42', '2026-11-04 16:06:12'),
(11, 8, 1, 1, 'rent', '2026-11-01', '2026-11-01', '2026-11-30', '2026-11-01', 2500000.00, 0.00, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, 0.00, 0.00, 2500000.00, 'unpaid', NULL, NULL, 4, '2026-11-04 08:38:05', '2026-11-04 13:47:55'),
(12, 9, 2, 1, 'utility', '2026-10-01', '2026-10-15', '2026-10-31', '2026-11-05', 0.00, 180000.00, NULL, NULL, NULL, 90000.00, NULL, NULL, NULL, 100000.00, 0.00, 370000.00, 'paid', '2026-11-02 09:20:00', NULL, NULL, '2026-11-04 08:38:05', '2026-11-04 13:27:01'),
(13, 10, 4, 1, 'utility', '2026-10-01', '2026-10-01', '2026-10-31', '2026-11-05', 0.00, 310000.00, NULL, NULL, NULL, 150000.00, NULL, NULL, NULL, 100000.00, 0.00, 560000.00, 'unpaid', NULL, NULL, NULL, '2026-11-04 08:38:05', '2026-11-04 13:27:01'),
(14, 9, 2, 1, 'rent', '2026-10-15', '2026-10-15', '2026-11-14', '2026-10-15', 2800000.00, 0.00, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, 0.00, 0.00, 2800000.00, 'paid', '2026-10-16 08:45:00', NULL, NULL, '2026-11-04 08:38:05', '2026-11-04 13:27:01'),
(15, 11, 6, 1, 'utility', '2026-10-01', '2026-10-01', '2026-10-31', '2026-11-05', 0.00, 170000.00, NULL, NULL, NULL, 85000.00, NULL, NULL, NULL, 100000.00, 0.00, 355000.00, 'unpaid', NULL, NULL, NULL, '2026-11-04 08:38:05', '2026-11-04 13:27:01'),
(16, 10, 4, 1, 'rent', '2026-09-01', '2026-09-01', '2026-11-30', '2026-09-01', 9600000.00, 0.00, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, 0.00, 0.00, 9600000.00, 'paid', '2026-09-02 14:30:00', NULL, NULL, '2026-11-04 08:38:05', '2026-11-04 13:27:01'),
(17, 11, 6, 1, 'rent', '2026-10-01', '2026-10-01', '2026-12-31', '2026-10-01', 7800000.00, 0.00, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, 0.00, 0.00, 7800000.00, 'unpaid', NULL, NULL, NULL, '2026-11-04 08:38:05', '2026-11-04 13:27:01'),
(18, 12, 7, 1, 'rent', '2026-10-20', '2026-10-20', '2026-11-19', '2026-10-20', 2900000.00, 0.00, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, 0.00, 0.00, 2900000.00, 'unpaid', NULL, NULL, NULL, '2026-11-04 08:38:05', '2026-11-04 13:27:01'),
(22, 12, 7, 1, 'utility', '2026-10-01', '2026-10-01', '2026-10-31', '2026-11-05', 0.00, 2000.00, 20.000, 21.000, 2000.00, 2000.00, 17.000, 18.000, 2000.00, 10000.00, 0.00, 14000.00, 'unpaid', NULL, NULL, NULL, '2026-11-05 06:15:34', '2026-11-05 06:53:43');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `invoice_participants`
--

CREATE TABLE `invoice_participants` (
  `invoice_id` int(10) UNSIGNED NOT NULL,
  `tenant_id` int(10) UNSIGNED NOT NULL,
  `contract_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `invoice_participants`
--

INSERT INTO `invoice_participants` (`invoice_id`, `tenant_id`, `contract_id`) VALUES
(4, 1, 4),
(6, 1, 4),
(7, 1, 4),
(4, 2, 8),
(6, 2, 8),
(11, 2, 8),
(12, 3, 9),
(14, 3, 9),
(13, 4, 10),
(16, 4, 10),
(15, 5, 11),
(17, 5, 11),
(18, 6, 12),
(22, 6, 12);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `rooms`
--

CREATE TABLE `rooms` (
  `id` int(10) UNSIGNED NOT NULL,
  `room_number` varchar(20) NOT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `capacity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `status` enum('available','occupied','maintenance') NOT NULL DEFAULT 'available',
  `description` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `rooms`
--

INSERT INTO `rooms` (`id`, `room_number`, `price`, `capacity`, `status`, `description`, `created_at`, `updated_at`) VALUES
(1, '101', 2500000.00, 4, 'available', 'Chưa có mô tả', '2026-10-12 04:45:34', '2026-12-17 00:27:38'),
(2, '102', 2500000.00, 4, 'available', 'Chưa có mô tả', '2026-10-24 13:01:16', '2026-11-20 05:18:05'),
(3, '103', 2500000.00, 4, 'available', 'Chưa có mô tả', '2026-10-24 13:01:36', '2026-10-26 14:12:46'),
(4, '104', 2500000.00, 4, 'available', 'Chưa có mô tả', '2026-11-02 13:28:12', '2026-12-17 00:27:38'),
(5, '105', 2500000.00, 3, 'available', 'Chưa có mô tả', '2026-11-02 13:30:01', '2026-11-02 13:30:46'),
(6, '201', 2600000.00, 2, 'occupied', 'Phòng tầng 2, nhiều ánh sáng tự nhiên.', '2026-11-04 08:38:05', '2026-11-04 08:38:05'),
(7, '202', 2900000.00, 2, 'available', 'Phòng có điều hòa và máy nước nóng.', '2026-11-04 08:38:05', '2026-11-20 05:18:05'),
(8, '203', 2400000.00, 1, 'maintenance', 'Đang sơn sửa và thay mới thiết bị.', '2026-11-04 08:38:05', '2026-11-04 08:38:05'),
(9, '204', 3500000.00, 3, 'available', 'Phòng rộng, nội thất cơ bản.', '2026-11-04 08:38:05', '2026-11-04 08:38:05');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tenants`
--

CREATE TABLE `tenants` (
  `id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `citizen_id` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tenants`
--

INSERT INTO `tenants` (`id`, `full_name`, `phone`, `citizen_id`, `email`, `address`, `created_at`, `updated_at`) VALUES
(1, 'Nguyễn Văn A', '0963123123', '1234567890', 'NVA@gmail.com', 'Cầu Giấy, Hà Nội', '2026-10-12 04:46:29', '2026-11-04 08:50:14'),
(2, 'Nguyễn Minh Anh', '0905123456', '079100000001', 'minhanh@gmail.com', 'Cầu Giấy, Hà Nội', '2026-11-04 08:38:05', '2026-11-04 15:01:10'),
(3, 'Trần Quốc Bảo', '0916234567', '079100000002', 'quocbao@gmail.com', 'Đống Đa, Hà Nội', '2026-11-04 08:38:05', '2026-11-04 15:01:17'),
(4, 'Lê Thu Hà', '0987345634', '079100000003', 'thuha@gmail.com', 'Thanh Xuân, Hà Nội', '2026-11-04 08:38:05', '2026-11-05 09:58:37'),
(5, 'Phạm Hoàng Nam', '0938456789', '079100000004', 'hoangnam@gmail.com', 'Nam Từ Liêm, Hà Nội', '2026-11-04 08:38:05', '2026-11-04 15:01:13'),
(6, 'Vũ Ngọc Lan', '0979567890', '079100000005', 'ngoclan@gmail.com', 'Hai Bà Trưng, Hà Nội', '2026-11-04 08:38:05', '2026-11-04 15:01:20'),
(18, 'Mai Thị Thương', '0885641233', '050564984892', 'maithuong@gmail.com', 'Hai Bà Trưng Hà Nội', '2026-11-04 15:00:56', '2026-11-04 15:00:56');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('landlord','tenant') NOT NULL DEFAULT 'landlord',
  `tenant_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `username`, `password_hash`, `full_name`, `role`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2y$10$fn1.nv/fVZPztIZl/k35CO7rQ5r5gIK.u/0hVUlDSsps9bo9tZmfS', 'Nguyễn Hoàng Anh', 'landlord', NULL, '2026-10-12 04:21:27', '2026-10-24 10:30:17'),
(2, 'thue1', '$2y$10$irnr2EM0eg331BRXDNoRsu3A0F4DoyjqZ3Oy43Tnexe1TEpTL1AOW', 'Nguyễn Văn A', 'tenant', 1, '2026-10-24 10:33:31', '2026-10-24 10:33:31'),
(3, 'lethuha', '$2y$10$tjjo9YedYcl9SrQl2Iw/pOe3uByCdYgTaLPf6T1mBMybMC9MvHUdy', 'Lê Thu Hà', 'tenant', 4, '2026-11-04 15:26:30', '2026-11-04 15:26:30'),
(4, 'nguyenminhanh', '$2y$10$pGKJOj3JYtFDPuQ1BngQwuQLh6BmMmU80OyvoLbnpJLuUi/hWo6WW', 'Nguyễn Minh Anh', 'tenant', 2, '2026-11-04 15:26:53', '2026-11-04 15:26:53');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `contracts`
--
ALTER TABLE `contracts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_contracts_room_status` (`room_id`,`status`),
  ADD KEY `idx_contracts_tenant` (`tenant_id`),
  ADD KEY `idx_contracts_end_date` (`end_date`),
  ADD KEY `idx_contracts_user` (`user_id`);

--
-- Chỉ mục cho bảng `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_invoices_contract_month_type` (`contract_id`,`billing_month`,`invoice_type`),
  ADD UNIQUE KEY `uq_invoices_room_month_type` (`room_id`,`billing_month`,`invoice_type`),
  ADD UNIQUE KEY `uq_invoices_sepay_transaction` (`sepay_transaction_id`),
  ADD KEY `idx_invoices_status` (`status`),
  ADD KEY `idx_invoices_billing_month` (`billing_month`),
  ADD KEY `idx_invoices_user` (`user_id`),
  ADD KEY `idx_invoices_room_period` (`room_id`,`period_start`,`period_end`),
  ADD KEY `idx_invoices_merged_into` (`merged_into_invoice_id`);

--
-- Chỉ mục cho bảng `invoice_participants`
--
ALTER TABLE `invoice_participants`
  ADD PRIMARY KEY (`invoice_id`,`tenant_id`),
  ADD UNIQUE KEY `uq_invoice_participant_contract` (`invoice_id`,`contract_id`),
  ADD KEY `idx_invoice_participants_tenant` (`tenant_id`),
  ADD KEY `idx_invoice_participants_contract` (`contract_id`);

--
-- Chỉ mục cho bảng `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_rooms_room_number` (`room_number`),
  ADD KEY `idx_rooms_status` (`status`);

--
-- Chỉ mục cho bảng `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_tenants_citizen_id` (`citizen_id`),
  ADD KEY `idx_tenants_full_name` (`full_name`),
  ADD KEY `idx_tenants_phone` (`phone`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_username` (`username`),
  ADD UNIQUE KEY `uq_users_tenant` (`tenant_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `contracts`
--
ALTER TABLE `contracts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `tenants`
--
ALTER TABLE `tenants`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `contracts`
--
ALTER TABLE `contracts`
  ADD CONSTRAINT `fk_contracts_room` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_contracts_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_contracts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `fk_invoices_contract` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_invoices_merged_into` FOREIGN KEY (`merged_into_invoice_id`) REFERENCES `invoices` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_invoices_room` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_invoices_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `invoice_participants`
--
ALTER TABLE `invoice_participants`
  ADD CONSTRAINT `fk_invoice_participants_contract` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_invoice_participants_invoice` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_invoice_participants_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
