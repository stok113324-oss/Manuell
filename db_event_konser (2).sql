-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 09, 2026 at 04:28 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_event_konser`
--

-- --------------------------------------------------------

--
-- Table structure for table `artis`
--

CREATE TABLE `artis` (
  `id` int NOT NULL,
  `nama_artis` varchar(100) DEFAULT NULL,
  `genre` varchar(50) DEFAULT NULL,
  `asal` varchar(60) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `foto_kredit` varchar(150) DEFAULT NULL,
  `foto_sumber` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `artis`
--

INSERT INTO `artis` (`id`, `nama_artis`, `genre`, `asal`, `foto`, `foto_kredit`, `foto_sumber`) VALUES
(1, 'Fourtwenty', 'Pop', 'Indonesia', 'assets/images/artists/fourtwenty.webp', 'Foto disediakan pengguna', NULL),
(2, 'Avenged Sevenfold', 'Rock', 'USA', 'assets/images/artists/avenged-sevenfold.jpg', 'Giada Conti · CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Avenged_Sevenfold_(32509055635).jpg'),
(3, 'Barasuara', 'Indie Rock', 'Indonesia', 'assets/images/artists/barasuara.jpg', '746 Pictures · CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Gerald_Situmorang_-_Barasuara_-_Soundsation_Averland_2015_Deep_Forest.jpg'),
(4, 'Pamungkas', 'Pop', 'Indonesia', 'assets/images/artists/pamungkas.jpg', 'Foto disediakan pengguna', NULL),
(5, 'Reality Club', 'Indie Pop', 'Indonesia', 'assets/images/artists/reality-club.jpg', 'Patrick Cristiano · CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Reality_Club_in_Manila.jpg'),
(6, 'The Jeblogs', 'Indie Rock', 'Indonesia', 'assets/images/artists/the-jeblogs.webp', 'Foto disediakan pengguna', NULL),
(7, 'Tulus', 'Pop', 'Indonesia', 'assets/images/artists/tulus.jpg', 'Medcom Id · CC BY 3.0', 'https://commons.wikimedia.org/wiki/File:One_Intimate_Night_Concert_With_Tulus.jpg'),
(8, 'Dewa 19', 'Pop Rock', 'Indonesia', 'assets/images/artists/dewa-19.jpg', 'Irwandy Mazwir · CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Dewa_19.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `event`
--

CREATE TABLE `event` (
  `id` int NOT NULL,
  `penyelenggara_id` int DEFAULT NULL,
  `venue_id` int DEFAULT NULL,
  `nama_event` varchar(150) DEFAULT NULL,
  `tanggal_mulai` datetime DEFAULT NULL,
  `tanggal_selesai` datetime DEFAULT NULL,
  `deskripsi` text,
  `status` varchar(20) DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `event`
--

INSERT INTO `event` (`id`, `penyelenggara_id`, `venue_id`, `nama_event`, `tanggal_mulai`, `tanggal_selesai`, `deskripsi`, `status`, `gambar`) VALUES
(1, 1, 1, 'Solo Music Fest 2027', '2027-02-14 16:00:00', '2027-02-14 23:00:00', 'Festival musik tahunan', 'dijual', 'assets/images/solo-music-fest.jpg'),
(2, 2, 2, 'Jakarta Rock Night', '2027-03-20 18:00:00', '2027-03-20 23:30:00', 'Malam rock terbesar', 'dijual', 'assets/images/jakarta-rock-night.jpg'),
(3, 1, 3, 'Bandung Night Fest', '2027-05-04 17:00:00', '2027-05-04 22:00:00', 'Festival musik malam di Bandung', 'dijual', 'assets/images/bandung-night-fest.jpg'),
(5, 1, 1, 'Prambanan Jazz', '2026-12-09 20:00:00', '2026-12-09 00:59:00', '', 'dijual', '');

-- --------------------------------------------------------

--
-- Table structure for table `e_tiket`
--

CREATE TABLE `e_tiket` (
  `id` int NOT NULL,
  `transaksi_id` int DEFAULT NULL,
  `kode_tiket` varchar(64) DEFAULT NULL,
  `status_checkin` tinyint DEFAULT '0',
  `waktu_checkin` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `e_tiket`
--

INSERT INTO `e_tiket` (`id`, `transaksi_id`, `kode_tiket`, `status_checkin`, `waktu_checkin`) VALUES
(1, 1, 'ETK-0001', 0, NULL),
(2, 1, 'ETK-0002', 0, NULL),
(3, 2, 'ETK-D84A5B81', 0, NULL),
(4, 2, 'ETK-9DF02940', 0, NULL),
(5, 2, 'ETK-B58BA693', 0, NULL),
(6, 2, 'ETK-C6C5DFBB', 0, NULL),
(7, 2, 'ETK-EA910372', 0, NULL),
(8, 3, 'ETK-B6365AC6', 0, NULL),
(9, 3, 'ETK-D6ADAD6D', 0, NULL),
(10, 3, 'ETK-533545D0', 0, NULL),
(11, 3, 'ETK-E6C1E7BD', 0, NULL),
(12, 3, 'ETK-18EB32EE', 0, NULL),
(13, 3, 'ETK-10E4BBCB', 0, NULL),
(14, 3, 'ETK-D02FC8CA', 0, NULL),
(15, 3, 'ETK-BB88D5D6', 0, NULL),
(16, 3, 'ETK-7853C2CF', 0, NULL),
(17, 3, 'ETK-515084C1', 0, NULL),
(18, 4, 'ETK-283CCA1E', 0, NULL),
(19, 4, 'ETK-7F201413', 0, NULL),
(20, 4, 'ETK-305611CE', 0, NULL),
(21, 4, 'ETK-4DEBA23F', 0, NULL),
(22, 4, 'ETK-2F63FDB2', 0, NULL),
(23, 5, 'ETK-FA5E737F', 0, NULL),
(24, 5, 'ETK-0E85B661', 0, NULL),
(25, 5, 'ETK-74BA84E6', 0, NULL),
(26, 5, 'ETK-9C6599BF', 0, NULL),
(27, 5, 'ETK-69EA805E', 0, NULL),
(28, 6, 'ETK-1FE546D5', 0, NULL),
(29, 6, 'ETK-0E8A9E5B', 0, NULL),
(30, 6, 'ETK-653A2569', 0, NULL),
(31, 7, 'ETK-EC104461', 0, NULL),
(32, 7, 'ETK-B867FB11', 0, NULL),
(33, 7, 'ETK-BF47303C', 0, NULL),
(34, 7, 'ETK-CE0652B4', 0, NULL),
(35, 7, 'ETK-93A54C6F', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `kategori_tiket`
--

CREATE TABLE `kategori_tiket` (
  `id` int NOT NULL,
  `event_id` int DEFAULT NULL,
  `nama_kategori` varchar(50) DEFAULT NULL,
  `harga` decimal(12,2) DEFAULT NULL,
  `kuota` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori_tiket`
--

INSERT INTO `kategori_tiket` (`id`, `event_id`, `nama_kategori`, `harga`, `kuota`) VALUES
(1, 1, 'Reguler', 150000.00, 1000),
(2, 1, 'VIP', 500000.00, 185),
(3, 2, 'Festival', 250000.00, 787),
(4, 3, 'Reguler', 150000.00, 995);

-- --------------------------------------------------------

--
-- Table structure for table `lineup_event`
--

CREATE TABLE `lineup_event` (
  `id` int NOT NULL,
  `event_id` int DEFAULT NULL,
  `artis_id` int DEFAULT NULL,
  `jam_tampil` time DEFAULT NULL,
  `urutan_tampil` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `lineup_event`
--

INSERT INTO `lineup_event` (`id`, `event_id`, `artis_id`, `jam_tampil`, `urutan_tampil`) VALUES
(1, 1, 1, '18:00:00', 1),
(2, 1, 3, '20:00:00', 2),
(3, 2, 2, '19:00:00', 1),
(4, 1, 4, NULL, 3),
(5, 1, 5, NULL, 4),
(6, 1, 6, NULL, 5),
(7, 2, 4, NULL, 2),
(8, 2, 5, NULL, 3),
(9, 2, 6, NULL, 4),
(10, 3, 3, '17:00:00', 1),
(11, 3, 4, '18:00:00', 2),
(12, 3, 5, '19:00:00', 3),
(13, 3, 7, '20:00:00', 4),
(14, 3, 8, '21:00:00', 5);

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id` int NOT NULL,
  `transaksi_id` int DEFAULT NULL,
  `metode` varchar(30) DEFAULT NULL,
  `kode_pembayaran` varchar(40) DEFAULT NULL,
  `jumlah_bayar` decimal(12,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'menunggu',
  `batas_waktu` datetime DEFAULT NULL,
  `waktu_bayar` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pembayaran`
--

INSERT INTO `pembayaran` (`id`, `transaksi_id`, `metode`, `kode_pembayaran`, `jumlah_bayar`, `status`, `batas_waktu`, `waktu_bayar`) VALUES
(1, 4, 'DANA', 'PAY-4732C95F', 2500000.00, 'berhasil', '2026-11-20 13:08:05', '2026-11-20 12:53:15'),
(2, 5, 'QRIS', 'QRIS-B32BFAC911', 2500000.00, 'berhasil', '2026-11-25 14:08:16', '2026-11-25 13:53:22'),
(3, 6, 'DANA', 'PAY-9CD7F6C8', 750000.00, 'berhasil', '2026-12-02 22:07:21', '2026-12-02 21:52:21'),
(4, 7, 'QRIS', 'PAY-9CFEA517', 750000.00, 'berhasil', '2026-12-02 22:23:53', '2026-12-02 22:08:53');

-- --------------------------------------------------------

--
-- Table structure for table `pembeli`
--

CREATE TABLE `pembeli` (
  `id` int NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pembeli`
--

INSERT INTO `pembeli` (`id`, `nama`, `email`, `telepon`) VALUES
(1, 'Budi Santoso', 'budi@mail.com', '08123456789'),
(2, 'Siti Aminah', 'siti@mail.com', '08198765432'),
(3, 'Shakira', 'shakshak@gmail.com', '08123456789'),
(4, 'Wahyu Kopling', 'star@coba.com', '08123456789'),
(5, 'Immanuel I.N', 'imam@email.id', '08123456789');

-- --------------------------------------------------------

--
-- Table structure for table `penyelenggara`
--

CREATE TABLE `penyelenggara` (
  `id` int NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `penyelenggara`
--

INSERT INTO `penyelenggara` (`id`, `nama`, `email`, `telepon`, `alamat`) VALUES
(1, 'Java Live Production', 'info@javalive.id', '0271123456', 'Surakarta'),
(2, 'Nusantara Entertainment', 'hello@nusaent.id', '0215550123', 'Jakarta');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_tiket`
--

CREATE TABLE `transaksi_tiket` (
  `id` int NOT NULL,
  `pembeli_id` int DEFAULT NULL,
  `kategori_tiket_id` int DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `total_harga` decimal(12,2) DEFAULT NULL,
  `status_pembayaran` varchar(20) DEFAULT NULL,
  `tanggal_transaksi` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `transaksi_tiket`
--

INSERT INTO `transaksi_tiket` (`id`, `pembeli_id`, `kategori_tiket_id`, `jumlah`, `total_harga`, `status_pembayaran`, `tanggal_transaksi`) VALUES
(1, 1, 1, 2, 300000.00, 'lunas', '2026-11-17 08:18:39'),
(2, 1, 2, 5, 2500000.00, 'lunas', '2026-11-17 19:20:26'),
(3, 1, 3, 10, 2500000.00, 'lunas', '2026-11-20 12:36:03'),
(4, 3, 2, 5, 2500000.00, 'lunas', '2026-11-20 12:53:05'),
(5, 3, 2, 5, 2500000.00, 'lunas', '2026-11-25 13:53:16'),
(6, 4, 3, 3, 750000.00, 'lunas', '2026-12-02 21:52:21'),
(7, 4, 4, 5, 750000.00, 'lunas', '2026-12-02 22:08:53');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `role` varchar(10) DEFAULT 'user',
  `pembeli_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password_hash`, `role`, `pembeli_id`) VALUES
(1, 'Administrator', 'admin@konser.com', 'scrypt:32768:8:1$kMLYoK42Dkeim5eN$3ed58464912363f6aabae7ddd21d0cbffd3d25f280fa2598bc30a8d57226755bc5b9181644e5c1029739f1f0c2e2ae0669180e16cdf1d0db5f37bd2aace896c2', 'admin', NULL),
(2, 'Immanuel I.N', 'imam@email.id', 'scrypt:32768:8:1$0FXsH0F0YKbQWpp9$aabc694fceea2cbb6a103729c0beeac0a60ff9bfda3d0263154b5e14d597145d943849c0ec193457e7068125c00dbad7e6c1de458deee8003274cd32b6a980a4', 'user', 5);

-- --------------------------------------------------------

--
-- Table structure for table `venue`
--

CREATE TABLE `venue` (
  `id` int NOT NULL,
  `nama_venue` varchar(100) DEFAULT NULL,
  `kota` varchar(60) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `kapasitas` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `venue`
--

INSERT INTO `venue` (`id`, `nama_venue`, `kota`, `alamat`, `kapasitas`) VALUES
(1, 'Benteng Vastenburg', 'Surakarta', 'Jl. Jend. Sudirman', 5000),
(2, 'Istora Senayan', 'Jakarta', 'Senayan', 7000),
(3, 'Laswi Heritage', 'Bandung', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `artis`
--
ALTER TABLE `artis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event`
--
ALTER TABLE `event`
  ADD PRIMARY KEY (`id`),
  ADD KEY `penyelenggara_id` (`penyelenggara_id`),
  ADD KEY `venue_id` (`venue_id`);

--
-- Indexes for table `e_tiket`
--
ALTER TABLE `e_tiket`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_tiket` (`kode_tiket`),
  ADD KEY `transaksi_id` (`transaksi_id`);

--
-- Indexes for table `kategori_tiket`
--
ALTER TABLE `kategori_tiket`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `lineup_event`
--
ALTER TABLE `lineup_event`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`),
  ADD KEY `artis_id` (`artis_id`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaksi_id` (`transaksi_id`);

--
-- Indexes for table `pembeli`
--
ALTER TABLE `pembeli`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penyelenggara`
--
ALTER TABLE `penyelenggara`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaksi_tiket`
--
ALTER TABLE `transaksi_tiket`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pembeli_id` (`pembeli_id`),
  ADD KEY `kategori_tiket_id` (`kategori_tiket_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `pembeli_id` (`pembeli_id`);

--
-- Indexes for table `venue`
--
ALTER TABLE `venue`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `artis`
--
ALTER TABLE `artis`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `event`
--
ALTER TABLE `event`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `e_tiket`
--
ALTER TABLE `e_tiket`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `kategori_tiket`
--
ALTER TABLE `kategori_tiket`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `lineup_event`
--
ALTER TABLE `lineup_event`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `pembeli`
--
ALTER TABLE `pembeli`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `penyelenggara`
--
ALTER TABLE `penyelenggara`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `transaksi_tiket`
--
ALTER TABLE `transaksi_tiket`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `venue`
--
ALTER TABLE `venue`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `event`
--
ALTER TABLE `event`
  ADD CONSTRAINT `event_ibfk_1` FOREIGN KEY (`penyelenggara_id`) REFERENCES `penyelenggara` (`id`),
  ADD CONSTRAINT `event_ibfk_2` FOREIGN KEY (`venue_id`) REFERENCES `venue` (`id`);

--
-- Constraints for table `e_tiket`
--
ALTER TABLE `e_tiket`
  ADD CONSTRAINT `e_tiket_ibfk_1` FOREIGN KEY (`transaksi_id`) REFERENCES `transaksi_tiket` (`id`);

--
-- Constraints for table `kategori_tiket`
--
ALTER TABLE `kategori_tiket`
  ADD CONSTRAINT `kategori_tiket_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `event` (`id`);

--
-- Constraints for table `lineup_event`
--
ALTER TABLE `lineup_event`
  ADD CONSTRAINT `lineup_event_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `event` (`id`),
  ADD CONSTRAINT `lineup_event_ibfk_2` FOREIGN KEY (`artis_id`) REFERENCES `artis` (`id`);

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`transaksi_id`) REFERENCES `transaksi_tiket` (`id`);

--
-- Constraints for table `transaksi_tiket`
--
ALTER TABLE `transaksi_tiket`
  ADD CONSTRAINT `transaksi_tiket_ibfk_1` FOREIGN KEY (`pembeli_id`) REFERENCES `pembeli` (`id`),
  ADD CONSTRAINT `transaksi_tiket_ibfk_2` FOREIGN KEY (`kategori_tiket_id`) REFERENCES `kategori_tiket` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`pembeli_id`) REFERENCES `pembeli` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
