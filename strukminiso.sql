-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 24 Des 2024 pada 21.40
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `strukminiso`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cabang`
--

CREATE TABLE `cabang` (
  `ID_cabang` varchar(35) NOT NULL,
  `lokasi_cabang` varchar(50) DEFAULT NULL,
  `kode_pos` int(30) DEFAULT NULL,
  `ID_perusahaan` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `cabang`
--

INSERT INTO `cabang` (`ID_cabang`, `lokasi_cabang`, `kode_pos`, `ID_perusahaan`) VALUES
('cbg-001', 'Jakarta', 12301, 'PER-20240101-001'),
('cbg-002', 'Depok', 13403, 'PER-20240101-001'),
('cbg-003', 'Bogor', 15301, 'PER-20240101-001'),
('cbg-004', 'Bekasi', 17606, 'PER-20240101-001'),
('cbg-005', 'Bandung', 14403, 'PER-20240101-001'),
('cbg-006', 'Surabaya', 16505, 'PER-20240101-001');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kasir`
--

CREATE TABLE `kasir` (
  `ID_kasir` int(15) NOT NULL,
  `no_kasir` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kasir`
--

INSERT INTO `kasir` (`ID_kasir`, `no_kasir`) VALUES
(1, 'D01'),
(2, 'D02'),
(3, 'D03');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran`
--

CREATE TABLE `pembayaran` (
  `no_seri` varchar(100) NOT NULL,
  `tgl_beli` date DEFAULT NULL,
  `wkt_beli` time DEFAULT NULL,
  `uang_byr` int(30) DEFAULT NULL,
  `kembalian` int(50) DEFAULT NULL,
  `ID_tagihan` varchar(100) DEFAULT NULL,
  `ID_kasir` int(15) DEFAULT NULL,
  `ID_cabang` varchar(35) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pembayaran`
--

INSERT INTO `pembayaran` (`no_seri`, `tgl_beli`, `wkt_beli`, `uang_byr`, `kembalian`, `ID_tagihan`, `ID_kasir`, `ID_cabang`) VALUES
('20180928028', '2023-04-10', '13:00:00', 140000, 0, 'MNS-20241206-001', 1, 'cbg-001'),
('20180928029', '2023-04-10', '13:00:00', 100000, 2100, 'MNS-20241206-002', 2, 'cbg-002'),
('20180928030', '2023-04-11', '13:45:00', 35000, 2000, 'MNS-20241206-003', 3, 'cbg-003'),
('20180928031', '2023-05-13', '15:10:00', 75000, 0, 'MNS-20241206-004', 1, 'cbg-004'),
('20180928032', '2023-05-13', '15:10:00', 70000, 7000, 'MNS-20241206-005', 2, 'cbg-005'),
('20180928033', '2023-06-02', '12:00:00', 30000, 3600, 'MNS-20241206-006', 3, 'cbg-006'),
('20180928034', '2023-06-02', '12:35:00', 30000, 1500, 'MNS-20241206-007', 1, 'cbg-001'),
('20180928035', '2023-06-02', '12:40:00', 150000, 3000, 'MNS-20241206-008', 2, 'cbg-002'),
('20180928036', '2023-06-02', '12:45:00', 50000, 500, 'MNS-20241206-009', 3, 'cbg-003'),
('20180928037', '2023-07-12', '15:20:00', 135000, 3000, 'MNS-20241206-010', 1, 'cbg-004'),
('20180928038', '2023-07-12', '16:25:00', 65000, 4500, 'MNS-20241206-011', 2, 'cbg-005'),
('20180928039', '2023-07-13', '16:45:00', 30000, 2500, 'MNS-20241206-012', 3, 'cbg-006'),
('20180928040', '2023-07-13', '16:45:00', 50000, 500, 'MNS-20241206-013', 1, 'cbg-001'),
('20180928041', '2023-08-20', '11:20:00', 200000, 2000, 'MNS-20241206-014', 2, 'cbg-002'),
('20180928042', '2023-08-22', '13:25:00', 155000, 1000, 'MNS-20241206-015', 3, 'cbg-003'),
('20180928043', '2023-08-25', '13:50:00', 220000, 0, 'MNS-20241206-016', 1, 'cbg-004'),
('20180928044', '2023-08-25', '14:25:00', 90000, 2000, 'MNS-20241206-017', 2, 'cbg-005'),
('20180928045', '2023-09-15', '17:00:00', 55000, 0, 'MNS-20241206-018', 3, 'cbg-006'),
('20180928046', '2023-09-17', '17:30:00', 35000, 2000, 'MNS-20241206-019', 1, 'cbg-001'),
('20180928047', '2023-09-24', '19:00:00', 30000, 1500, 'MNS-20241206-020', 2, 'cbg-002');

-- --------------------------------------------------------

--
-- Struktur dari tabel `perusahaan`
--

CREATE TABLE `perusahaan` (
  `ID_perusahaan` varchar(100) NOT NULL,
  `npwp` varchar(100) DEFAULT NULL,
  `nama_PT` varchar(100) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `no_telp` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `perusahaan`
--

INSERT INTO `perusahaan` (`ID_perusahaan`, `npwp`, `nama_PT`, `email`, `no_telp`) VALUES
('PER-20240101-001', '80.324.697.4-034.000', 'PT.MINISO INTERNAS', 'customerservices.id@gmail.com', '081388880966');

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk`
--

CREATE TABLE `produk` (
  `ID_produk` varchar(35) NOT NULL,
  `nama_produk` varchar(50) DEFAULT NULL,
  `harga` int(30) DEFAULT NULL,
  `diskon` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `produk`
--

INSERT INTO `produk` (`ID_produk`, `nama_produk`, `harga`, `diskon`) VALUES
('P001', 'We Bare Bear', 70000, '5%'),
('P002', 'Tumblr Minion', 89000, '0%'),
('P003', 'Acne Patch', 15000, '0%'),
('P004', 'Tas Kanvas', 75000, '10%'),
('P005', 'Gantungan Kunci', 20000, '0%'),
('P006', 'Pouch Kosmetik', 12000, '0%'),
('P007', 'Jam Dinding', 25000, '0%'),
('P008', 'Bantal Leher', 35000, '5%'),
('P009', 'Payung', 15000, '0%'),
('P010', 'Bantal Kursi', 60000, '0%'),
('P011', 'Tas Selempang', 55000, '0%'),
('P012', 'Jepitan Rambut', 5000, '0%'),
('P013', 'Clay Mask', 15000, '0%'),
('P014', 'Tas Sekolah', 110000, '0%'),
('P015', 'Parfum', 70000, '0%'),
('P016', 'Keyboard', 200000, '0%'),
('P017', 'Kipas', 80000, '0%'),
('P018', 'Lampu Tidur', 50000, '0%'),
('P019', 'Casing HP', 30000, '0%'),
('P020', 'Sisir', 25000, '0%');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tagihan`
--

CREATE TABLE `tagihan` (
  `ID_tagihan` varchar(50) NOT NULL,
  `qty` int(10) DEFAULT NULL,
  `total_harga` varchar(50) DEFAULT NULL,
  `pajak` varchar(50) DEFAULT NULL,
  `grand_total` varchar(50) DEFAULT NULL,
  `ID_produk` varchar(35) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tagihan`
--

INSERT INTO `tagihan` (`ID_tagihan`, `qty`, `total_harga`, `pajak`, `grand_total`, `ID_produk`) VALUES
('MNS-20241206-001', 2, '140000', '14000', '140000', 'P001'),
('MNS-20241206-002', 1, '89000', '8900', '97900', 'P002'),
('MNS-20241206-003', 2, '30000', '3000', '33000', 'P003'),
('MNS-20241206-004', 1, '75000', '7500', '82500', 'P004'),
('MNS-20241206-005', 3, '60000', '6000', '66000', 'P005'),
('MNS-20241206-006', 2, '24000', '2400', '26400', 'P006'),
('MNS-20241206-007', 1, '25000', '2500', '27500', 'P007'),
('MNS-20241206-008', 4, '140000', '14000', '154000', 'P008'),
('MNS-20241206-009', 3, '45000', '4500', '49500', 'P009'),
('MNS-20241206-010', 2, '120000', '12000', '132000', 'P010'),
('MNS-20241206-011', 1, '55000', '5500', '60500', 'P011'),
('MNS-20241206-012', 5, '25000', '2500', '27500', 'P012'),
('MNS-20241206-013', 3, '45000', '4500', '49500', 'P013'),
('MNS-20241206-014', 2, '220000', '22000', '242000', 'P014'),
('MNS-20241206-015', 2, '140000', '14000', '154000', 'P015'),
('MNS-20241206-016', 1, '200000', '20000', '220000', 'P016'),
('MNS-20241206-017', 1, '80000', '8000', '88000', 'P017'),
('MNS-20241206-018', 1, '50000', '5000', '55000', 'P018'),
('MNS-20241206-019', 1, '30000', '3000', '33000', 'P019'),
('MNS-20241206-020', 1, '25000', '2500', '27500', 'P020');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `cabang`
--
ALTER TABLE `cabang`
  ADD PRIMARY KEY (`ID_cabang`),
  ADD KEY `ID_perusahaan` (`ID_perusahaan`);

--
-- Indeks untuk tabel `kasir`
--
ALTER TABLE `kasir`
  ADD PRIMARY KEY (`ID_kasir`);

--
-- Indeks untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`no_seri`),
  ADD KEY `ID_tagihan` (`ID_tagihan`),
  ADD KEY `ID_kasir` (`ID_kasir`),
  ADD KEY `ID_cabang` (`ID_cabang`);

--
-- Indeks untuk tabel `perusahaan`
--
ALTER TABLE `perusahaan`
  ADD PRIMARY KEY (`ID_perusahaan`);

--
-- Indeks untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`ID_produk`);

--
-- Indeks untuk tabel `tagihan`
--
ALTER TABLE `tagihan`
  ADD PRIMARY KEY (`ID_tagihan`),
  ADD KEY `ID_produk` (`ID_produk`);

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `cabang`
--
ALTER TABLE `cabang`
  ADD CONSTRAINT `cabang_ibfk_1` FOREIGN KEY (`ID_perusahaan`) REFERENCES `perusahaan` (`ID_perusahaan`);

--
-- Ketidakleluasaan untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`ID_tagihan`) REFERENCES `tagihan` (`ID_tagihan`),
  ADD CONSTRAINT `pembayaran_ibfk_2` FOREIGN KEY (`ID_kasir`) REFERENCES `kasir` (`ID_kasir`),
  ADD CONSTRAINT `pembayaran_ibfk_3` FOREIGN KEY (`ID_cabang`) REFERENCES `cabang` (`ID_cabang`);

--
-- Ketidakleluasaan untuk tabel `tagihan`
--
ALTER TABLE `tagihan`
  ADD CONSTRAINT `tagihan_ibfk_1` FOREIGN KEY (`ID_produk`) REFERENCES `produk` (`ID_produk`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
