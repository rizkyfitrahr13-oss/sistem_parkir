CREATE DATABASE IF NOT EXISTS sistem_parkir CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sistem_parkir;

SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS activity_logs, login_logs, payments, parking_transactions, parking_settings, vehicle_types, users;
SET FOREIGN_KEY_CHECKS=1;

CREATE TABLE users (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin','petugas') NOT NULL DEFAULT 'petugas',
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE vehicle_types (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(40) NOT NULL UNIQUE,
  first_hour_rate DECIMAL(12,2) NOT NULL,
  next_hour_rate DECIMAL(12,2) NOT NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE parking_settings (
  id TINYINT UNSIGNED PRIMARY KEY,
  capacity SMALLINT UNSIGNED NOT NULL DEFAULT 10,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE parking_transactions (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  plate_number VARCHAR(15) NOT NULL,
  vehicle_type_id INT UNSIGNED NOT NULL,
  vehicle_type_name VARCHAR(40) NOT NULL,
  first_hour_rate DECIMAL(12,2) NOT NULL,
  next_hour_rate DECIMAL(12,2) NOT NULL,
  entry_time DATETIME NOT NULL,
  exit_time DATETIME NULL,
  duration_hours INT UNSIGNED NULL,
  total_amount DECIMAL(12,2) NULL,
  status ENUM('parked','paid') NOT NULL DEFAULT 'parked',
  entry_user_id INT UNSIGNED NOT NULL,
  exit_user_id INT UNSIGNED NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_parked_plate (status, plate_number), INDEX idx_entry (entry_time), INDEX idx_exit (exit_time),
  CONSTRAINT fk_tx_type FOREIGN KEY (vehicle_type_id) REFERENCES vehicle_types(id),
  CONSTRAINT fk_tx_entry_user FOREIGN KEY (entry_user_id) REFERENCES users(id),
  CONSTRAINT fk_tx_exit_user FOREIGN KEY (exit_user_id) REFERENCES users(id)
) ENGINE=InnoDB;
CREATE TABLE payments (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  transaction_id BIGINT UNSIGNED NOT NULL UNIQUE,
  amount_due DECIMAL(12,2) NOT NULL,
  amount_paid DECIMAL(12,2) NOT NULL,
  change_amount DECIMAL(12,2) NOT NULL,
  paid_at DATETIME NOT NULL,
  cashier_id INT UNSIGNED NOT NULL,
  CONSTRAINT fk_payment_tx FOREIGN KEY (transaction_id) REFERENCES parking_transactions(id),
  CONSTRAINT fk_payment_user FOREIGN KEY (cashier_id) REFERENCES users(id)
) ENGINE=InnoDB;
CREATE TABLE activity_logs (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id INT UNSIGNED NULL,
  activity VARCHAR(100) NOT NULL,
  description TEXT NULL,
  ip_address VARCHAR(45) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_activity_created (created_at),
  CONSTRAINT fk_activity_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE login_logs (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id INT UNSIGNED NULL,
  username VARCHAR(50) NOT NULL,
  event ENUM('login_success','login_failed','logout') NOT NULL,
  ip_address VARCHAR(45) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_login_created (created_at),
  CONSTRAINT fk_login_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB;

INSERT INTO parking_settings (id,capacity) VALUES (1,10);
INSERT INTO vehicle_types (name,first_hour_rate,next_hour_rate) VALUES ('Motor',2000,1000),('Mobil',5000,2000);
-- Password default admin: password (ganti setelah login). Hash bcrypt.
INSERT INTO users (name,username,password,role) VALUES ('Administrator','admin','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','admin');
INSERT INTO users (name,username,password,role) VALUES ('Petugas Demo','petugas','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','petugas');
