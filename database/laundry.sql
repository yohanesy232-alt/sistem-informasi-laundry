CREATE DATABASE IF NOT EXISTS laundry_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE laundry_db;
CREATE TABLE users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 username VARCHAR(50) NOT NULL UNIQUE,
 password VARCHAR(255) NOT NULL,
 nama VARCHAR(100) NOT NULL,
 level ENUM('admin','pelanggan') NOT NULL DEFAULT 'pelanggan',
 dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE layanan (
 id INT AUTO_INCREMENT PRIMARY KEY,
 nama_layanan VARCHAR(100) NOT NULL,
 harga_per_kg INT UNSIGNED NOT NULL,
 durasi_hari TINYINT UNSIGNED NOT NULL,
 dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE transaksi (
 id INT AUTO_INCREMENT PRIMARY KEY,
 id_user INT NOT NULL,
 id_layanan INT NOT NULL,
 berat_kg DECIMAL(8,2) NOT NULL,
 total BIGINT UNSIGNED NOT NULL,
 tgl_masuk DATE NOT NULL,
 status ENUM('diterima','dicuci','selesai','diambil') NOT NULL DEFAULT 'diterima',
 dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_transaksi_user FOREIGN KEY(id_user) REFERENCES users(id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT fk_transaksi_layanan FOREIGN KEY(id_layanan) REFERENCES layanan(id) ON UPDATE CASCADE ON DELETE RESTRICT,
 INDEX idx_transaksi_tanggal(tgl_masuk),
 INDEX idx_transaksi_status(status)
) ENGINE=InnoDB;
-- Password demo kedua akun adalah "password". Ganti setelah instalasi.
INSERT INTO users(username,password,nama,level) VALUES
('admin','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.','Administrator','admin'),
('pelanggan','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.','Pelanggan Demo','pelanggan');
INSERT INTO layanan(nama_layanan,harga_per_kg,durasi_hari) VALUES
('Cuci Kering',7000,2),('Cuci Setrika',9000,3),('Laundry Ekspres',15000,1);
