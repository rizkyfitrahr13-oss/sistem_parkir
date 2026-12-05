-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 05 Des 2026 pada 16.38
-- Versi server: 8.0.30
-- Versi PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `sistem_parkir`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `activity` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `activity`, `description`, `ip_address`, `created_at`) VALUES
(1, 1, 'login', 'Login berhasil', '::1', '2026-12-05 20:58:39'),
(2, 1, 'vehicle_entry', 'B1234ABC', '::1', '2026-12-05 20:59:25'),
(3, 1, 'vehicle_exit', 'B1234ABC', '::1', '2026-12-05 21:11:31'),
(4, 1, 'vehicle_entry', 'B1234ABC', '::1', '2026-12-05 21:11:39'),
(5, 1, 'user_management', 'Simpan akun petugas 1', '::1', '2026-12-05 21:12:02'),
(6, 1, 'logout', 'Logout', '::1', '2026-12-05 21:12:08'),
(7, 2, 'login', 'Login berhasil', '::1', '2026-12-05 21:12:13'),
(8, 2, 'vehicle_exit', 'B1234ABC', '::1', '2026-12-05 21:12:50'),
(9, 2, 'logout', 'Logout', '::1', '2026-12-05 21:13:02'),
(10, 1, 'login', 'Login berhasil', '::1', '2026-12-05 21:13:09'),
(11, 1, 'login', 'Login berhasil', '::1', '2026-12-05 23:33:18'),
(12, 1, 'logout', 'Logout', '::1', '2026-12-05 23:33:27'),
(13, 2, 'login', 'Login berhasil', '::1', '2026-12-05 23:33:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `login_logs`
--

CREATE TABLE `login_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event` enum('login_success','login_failed','logout') COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `login_logs`
--

INSERT INTO `login_logs` (`id`, `user_id`, `username`, `event`, `ip_address`, `created_at`) VALUES
(1, 1, 'admin', 'login_success', '::1', '2026-12-05 20:58:38'),
(2, 1, 'admin', 'logout', '::1', '2026-12-05 21:12:08'),
(3, 2, 'petugas 1', 'login_success', '::1', '2026-12-05 21:12:13'),
(4, 2, 'petugas 1', 'logout', '::1', '2026-12-05 21:13:02'),
(5, 1, 'admin', 'login_success', '::1', '2026-12-05 21:13:09'),
(6, NULL, 'admin', 'login_failed', '::1', '2026-12-05 23:33:12'),
(7, 1, 'admin', 'login_success', '::1', '2026-12-05 23:33:18'),
(8, 1, 'admin', 'logout', '::1', '2026-12-05 23:33:27'),
(9, 2, 'petugas 1', 'login_success', '::1', '2026-12-05 23:33:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `parking_settings`
--

CREATE TABLE `parking_settings` (
  `id` tinyint UNSIGNED NOT NULL,
  `capacity` smallint UNSIGNED NOT NULL DEFAULT '10',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `parking_settings`
--

INSERT INTO `parking_settings` (`id`, `capacity`, `updated_at`) VALUES
(1, 10, '2026-12-05 20:52:04');

-- --------------------------------------------------------

--
-- Struktur dari tabel `parking_transactions`
--

CREATE TABLE `parking_transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `plate_number` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_type_id` int UNSIGNED NOT NULL,
  `vehicle_type_name` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_hour_rate` decimal(12,2) NOT NULL,
  `next_hour_rate` decimal(12,2) NOT NULL,
  `entry_time` datetime NOT NULL,
  `exit_time` datetime DEFAULT NULL,
  `duration_hours` int UNSIGNED DEFAULT NULL,
  `total_amount` decimal(12,2) DEFAULT NULL,
  `status` enum('parked','paid') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'parked',
  `entry_user_id` int UNSIGNED NOT NULL,
  `exit_user_id` int UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `parking_transactions`
--

INSERT INTO `parking_transactions` (`id`, `plate_number`, `vehicle_type_id`, `vehicle_type_name`, `first_hour_rate`, `next_hour_rate`, `entry_time`, `exit_time`, `duration_hours`, `total_amount`, `status`, `entry_user_id`, `exit_user_id`, `created_at`) VALUES
(1, 'B1234ABC', 2, 'Mobil', 5000.00, 2000.00, '2026-12-05 13:59:25', '2026-12-05 21:11:31', 8, 19000.00, 'paid', 1, 1, '2026-12-05 20:59:25'),
(2, 'B1234ABC', 1, 'Motor', 2000.00, 1000.00, '2026-12-05 21:11:39', '2026-12-05 21:12:50', 1, 2000.00, 'paid', 1, 2, '2026-12-05 21:11:39');

-- --------------------------------------------------------

--
-- Struktur dari tabel `payments`
--

CREATE TABLE `payments` (
  `id` bigint UNSIGNED NOT NULL,
  `transaction_id` bigint UNSIGNED NOT NULL,
  `amount_due` decimal(12,2) NOT NULL,
  `amount_paid` decimal(12,2) NOT NULL,
  `change_amount` decimal(12,2) NOT NULL,
  `paid_at` datetime NOT NULL,
  `cashier_id` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `payments`
--

INSERT INTO `payments` (`id`, `transaction_id`, `amount_due`, `amount_paid`, `change_amount`, `paid_at`, `cashier_id`) VALUES
(1, 1, 19000.00, 19000.00, 0.00, '2026-12-05 21:11:31', 1),
(2, 2, 2000.00, 2000.00, 0.00, '2026-12-05 21:12:50', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','petugas') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'petugas',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `password`, `role`, `is_active`, `created_at`) VALUES
(1, 'Administrator', 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 1, '2026-12-05 20:52:05'),
(2, 'petugas 1', 'petugas 1', '$2y$10$8axuAmSDuZ2QhJcHkzde/OtXhioPtlrv0XSoCQ7y2rXh6FCrHGcza', 'petugas', 1, '2026-12-05 21:12:01');

-- --------------------------------------------------------

--
-- Struktur dari tabel `vehicle_types`
--

CREATE TABLE `vehicle_types` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_hour_rate` decimal(12,2) NOT NULL,
  `next_hour_rate` decimal(12,2) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `vehicle_types`
--

INSERT INTO `vehicle_types` (`id`, `name`, `first_hour_rate`, `next_hour_rate`, `is_active`, `created_at`) VALUES
(1, 'Motor', 2000.00, 1000.00, 1, '2026-12-05 20:52:05'),
(2, 'Mobil', 5000.00, 2000.00, 1, '2026-12-05 20:52:05');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_activity_created` (`created_at`),
  ADD KEY `fk_activity_user` (`user_id`);

--
-- Indeks untuk tabel `login_logs`
--
ALTER TABLE `login_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_login_created` (`created_at`),
  ADD KEY `fk_login_user` (`user_id`);

--
-- Indeks untuk tabel `parking_settings`
--
ALTER TABLE `parking_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `parking_transactions`
--
ALTER TABLE `parking_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_parked_plate` (`status`,`plate_number`),
  ADD KEY `idx_entry` (`entry_time`),
  ADD KEY `idx_exit` (`exit_time`),
  ADD KEY `fk_tx_type` (`vehicle_type_id`),
  ADD KEY `fk_tx_entry_user` (`entry_user_id`),
  ADD KEY `fk_tx_exit_user` (`exit_user_id`);

--
-- Indeks untuk tabel `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transaction_id` (`transaction_id`),
  ADD KEY `fk_payment_user` (`cashier_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `vehicle_types`
--
ALTER TABLE `vehicle_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `login_logs`
--
ALTER TABLE `login_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `parking_transactions`
--
ALTER TABLE `parking_transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `vehicle_types`
--
ALTER TABLE `vehicle_types`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `fk_activity_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `login_logs`
--
ALTER TABLE `login_logs`
  ADD CONSTRAINT `fk_login_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `parking_transactions`
--
ALTER TABLE `parking_transactions`
  ADD CONSTRAINT `fk_tx_entry_user` FOREIGN KEY (`entry_user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_tx_exit_user` FOREIGN KEY (`exit_user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_tx_type` FOREIGN KEY (`vehicle_type_id`) REFERENCES `vehicle_types` (`id`);

--
-- Ketidakleluasaan untuk tabel `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payment_tx` FOREIGN KEY (`transaction_id`) REFERENCES `parking_transactions` (`id`),
  ADD CONSTRAINT `fk_payment_user` FOREIGN KEY (`cashier_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
