-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 08, 2026 at 08:01 AM
-- Server version: 8.0.30
-- PHP Version: 8.2.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_rumahsakit`
--

-- --------------------------------------------------------

--
-- Table structure for table `dokter`
--

CREATE TABLE `dokter` (
  `id_dokter` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `spesialisasi` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dokter`
--

INSERT INTO `dokter` (`id_dokter`, `nama`, `spesialisasi`) VALUES
(1, 'dr. Andi Wijaya, Sp.PD', 'Spesialis Penyakit Dalam'),
(2, 'dr. Rina Amalia, Sp.A', 'Spesialis Anak'),
(3, 'dr. Budi Santoso, Sp.B', 'Spesialis Bedah Umum'),
(4, 'dr. Citra Dewi, Sp.OG', 'Spesialis Kebidanan dan Kandungan'),
(5, 'dr. Dian Pratama, Sp.M', 'Spesialis Mata'),
(6, 'dr. Eka Putra, Sp.THT-KL', 'Spesialis THT'),
(7, 'dr. Fitriani, Sp.KK', 'Spesialis Kulit dan Kelamin'),
(8, 'dr. Guntur Saputra, Sp.JP', 'Spesialis Jantung dan Pembuluh Darah'),
(9, 'dr. Hany Lestari, Sp.N', 'Spesialis Saraf'),
(10, 'dr. Irfan Bachdim, Sp.OT', 'Spesialis Bedah Orthopedi');

-- --------------------------------------------------------

--
-- Table structure for table `pasien`
--

CREATE TABLE `pasien` (
  `no_rm` varchar(15) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `alamat` text,
  `no_hp` varchar(15) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `jenis_layanan` varchar(50) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pasien`
--

INSERT INTO `pasien` (`no_rm`, `nama`, `alamat`, `no_hp`, `jenis_kelamin`, `jenis_layanan`, `tgl_lahir`) VALUES
('RM-2026-001', 'Ahmad Subagjo', 'Jl. Merdeka No. 12, Jakarta', '081234567890', 'L', 'BPJS', '1985-04-12'),
('RM-2026-002', 'Siti Aminah', 'Jl. Mawar No. 5, Bandung', '081398765432', 'P', 'Umum', '1990-11-23'),
('RM-2026-003', 'Budi Santoso', 'Jl. Sudirman Kav. 21, Surabaya', '085612345678', 'L', 'Asuransi Swasta', '1978-08-05'),
('RM-2026-004', 'Dewi Lestari', 'Jl. Anggrek No. 88, Semarang', '081901234567', 'P', 'BPJS', '1995-01-15'),
('RM-2026-005', 'Eko Prasetyo', 'Jl. Gatot Subroto No. 3, Medan', '082144556677', 'L', 'Umum', '1982-06-30'),
('RM-2026-006', 'Fitriani', 'Jl. Melati No. 14, Makassar', '087899887766', 'P', 'BPJS', '2000-09-09'),
('RM-2026-007', 'Guntur Wibowo', 'Jl. Diponegoro No. 45, Yogyakarta', '081122334455', 'L', 'Umum', '1965-12-25'),
('RM-2026-008', 'Hany Handayani', 'Jl. Pemuda No. 10, Palembang', '081355667788', 'P', 'Asuransi Swasta', '1993-03-18'),
('RM-2026-009', 'Irfan Hakim', 'Jl. Asia Afrika No. 7, Bandung', '085711223344', 'L', 'BPJS', '1988-07-22'),
('RM-2026-010', 'Joko Widodo', 'Jl. Solo No. 99, Surakarta', '081288990011', 'L', 'Umum', '1961-06-21'),
('RM-2026-011', 'Kartika Sari', 'Jl. Kartini No. 4, Balikpapan', '081933445566', 'P', 'BPJS', '1997-10-05'),
('RM-2026-012', 'Lukman Hakim', 'Jl. Pahlawan No. 12, Denpasar', '082266778899', 'L', 'Asuransi Swasta', '1980-02-14'),
('RM-2026-013', 'Mega Utami', 'Jl. Kenanga No. 32, Malang', '087711223355', 'P', 'Umum', '2002-05-29'),
('RM-2026-014', 'Nugroho Adi', 'Jl. Gajah Mada No. 50, Pontianak', '081244332211', 'L', 'BPJS', '1973-11-01'),
('RM-2026-015', 'Olivia Putri', 'Jl. Cendrawasih No. 8, Jayapura', '085299887766', 'P', 'Umum', '1996-08-17');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`id_dokter`);

--
-- Indexes for table `pasien`
--
ALTER TABLE `pasien`
  ADD PRIMARY KEY (`no_rm`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dokter`
--
ALTER TABLE `dokter`
  MODIFY `id_dokter` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
