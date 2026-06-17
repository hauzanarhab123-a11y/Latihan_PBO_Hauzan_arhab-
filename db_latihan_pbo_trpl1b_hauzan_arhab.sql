-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 17, 2026 at 02:58 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_latihan_pbo_trpl1b_hauzan_arhab`
--

-- --------------------------------------------------------

--
-- Table structure for table `tabel_tiket`
--

CREATE TABLE `tabel_tiket` (
  `id_tiket` int NOT NULL,
  `nama_film` varchar(100) NOT NULL,
  `jadwal_tayang` datetime NOT NULL,
  `jumlah_kursi` int NOT NULL,
  `harga_dasar_tiket` decimal(10,2) NOT NULL,
  `jenis_studio` enum('Regular','IMAX','Velvet') NOT NULL,
  `tipe_audio` varchar(50) DEFAULT NULL,
  `lokasi_baris` varchar(10) DEFAULT NULL,
  `kacamata_3d_id` varchar(50) DEFAULT NULL,
  `efek_gerak_fitur` varchar(50) DEFAULT NULL,
  `bantal_selimut_pack` varchar(50) DEFAULT NULL,
  `layanan_butler` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tabel_tiket`
--

INSERT INTO `tabel_tiket` (`id_tiket`, `nama_film`, `jadwal_tayang`, `jumlah_kursi`, `harga_dasar_tiket`, `jenis_studio`, `tipe_audio`, `lokasi_baris`, `kacamata_3d_id`, `efek_gerak_fitur`, `bantal_selimut_pack`, `layanan_butler`) VALUES
(1, 'Avengers: Endgame', '2026-06-18 13:00:00', 2, '40000.00', 'Regular', 'Dolby Digital', 'Row G', NULL, NULL, NULL, NULL),
(2, 'Spider-Man: No Way Home', '2026-06-18 15:30:00', 1, '40000.00', 'Regular', 'Dolby Atmos', 'Row E', NULL, NULL, NULL, NULL),
(3, 'Batman: The Dark Knight', '2026-06-18 18:00:00', 4, '35000.00', 'Regular', 'Dolby Digital', 'Row A', NULL, NULL, NULL, NULL),
(4, 'Kajiman', '2026-06-18 20:00:00', 2, '35000.00', 'Regular', 'DTS:X', 'Row C', NULL, NULL, NULL, NULL),
(5, 'Agak Laen', '2026-06-19 13:00:00', 3, '40000.00', 'Regular', 'Dolby Atmos', 'Row F', NULL, NULL, NULL, NULL),
(6, 'Black', '2026-06-19 15:15:00', 2, '40000.00', 'Regular', 'Dolby Digital', 'Row D', NULL, NULL, NULL, NULL),
(7, 'How to Make Millions Before Grandma Dies', '2026-06-19 17:30:00', 1, '40000.00', 'Regular', 'Dolby Atmos', 'Row B', NULL, NULL, NULL, NULL),
(8, 'Interstellar', '2026-06-18 19:00:00', 2, '60000.00', 'IMAX', NULL, NULL, 'IMAX-3D-001', 'Standard Shake', NULL, NULL),
(9, 'Avatar: The Way of Water', '2026-06-18 21:45:00', 3, '60000.00', 'IMAX', NULL, NULL, 'IMAX-3D-042', 'Premium Motion', NULL, NULL),
(10, 'hope', '2026-06-19 12:00:00', 2, '65000.00', 'IMAX', NULL, NULL, 'IMAX-3D-102', 'Heavy Vibration', NULL, NULL),
(11, 'Oppenheimer', '2026-06-19 15:00:00', 2, '65000.00', 'IMAX', NULL, NULL, 'IMAX-2D-NONE', 'Subtle Pitch', NULL, NULL),
(12, 'Godzilla x Kong', '2026-06-19 18:30:00', 4, '60000.00', 'IMAX', NULL, NULL, 'IMAX-3D-088', 'Intense Blast', NULL, NULL),
(13, 'Top Gun: Maverick', '2026-06-19 21:30:00', 1, '60000.00', 'IMAX', NULL, NULL, 'IMAX-2D-011', 'Jet Simulation', NULL, NULL),
(14, 'Doctor Strange MoM', '2026-06-20 10:00:00', 2, '70000.00', 'IMAX', NULL, NULL, 'IMAX-3D-005', 'Magic Surge', NULL, NULL),
(15, 'The Godfather', '2026-06-19 18:00:00', 2, '100000.00', 'Velvet', NULL, NULL, NULL, NULL, 'Twin Pack Deluxe', 'Personal Butler Service'),
(16, 'Inception', '2026-06-19 21:00:00', 2, '100000.00', 'Velvet', NULL, NULL, NULL, NULL, 'Single Pack Premium', 'Standard Butler'),
(17, 'Titanic', '2026-06-20 13:00:00', 2, '120000.00', 'Velvet', NULL, NULL, NULL, NULL, 'Suite Pack King', 'VVIP Butler'),
(18, 'La La Land', '2026-06-20 16:30:00', 2, '100000.00', 'Velvet', NULL, NULL, NULL, NULL, 'Twin Pack Standard', 'Call Button Only'),
(19, 'Past Lives', '2026-06-20 19:00:00', 2, '100000.00', 'Velvet', NULL, NULL, NULL, NULL, 'Single Pack Deluxe', 'Standard Butler'),
(20, 'The Conjuring', '2026-06-20 21:30:00', 2, '120000.00', 'Velvet', NULL, NULL, NULL, NULL, 'Twin Pack Premium', 'VVIP Butler');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tabel_tiket`
--
ALTER TABLE `tabel_tiket`
  ADD PRIMARY KEY (`id_tiket`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tabel_tiket`
--
ALTER TABLE `tabel_tiket`
  MODIFY `id_tiket` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
