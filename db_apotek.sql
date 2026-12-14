-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 05 Des 2026 pada 12.00
-- Versi server: 10.11.19-MariaDB
-- Versi PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `db_apotek`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `batch_stok`
--

CREATE TABLE `batch_stok` (
  `id_batch` int(11) NOT NULL,
  `id_stok_masuk` int(11) NOT NULL,
  `kode_obat` varchar(20) NOT NULL,
  `nomor_batch` varchar(100) DEFAULT NULL,
  `jumlah_masuk` int(11) NOT NULL,
  `sisa_stok` int(11) NOT NULL,
  `stok_dipesan` int(11) NOT NULL DEFAULT 0,
  `tanggal_kedaluwarsa` date NOT NULL
) ;

--
-- Dumping data untuk tabel `batch_stok`
--

INSERT INTO `batch_stok` (`id_batch`, `id_stok_masuk`, `kode_obat`, `nomor_batch`, `jumlah_masuk`, `sisa_stok`, `stok_dipesan`, `tanggal_kedaluwarsa`) VALUES
(1, 1, 'JKK12', 'nss', 12, 0, 0, '2026-12-31'),
(2, 2, 'JKK12', 'ayu72', 23, 16, 0, '2030-03-28'),
(3, 3, 'audad', '727', 123, 44, 0, '2026-11-28'),
(4, 4, 'audad', '425', 12, 11, 0, '2027-06-15'),
(5, 5, 'audad', '22', 22, 0, 0, '2026-11-27'),
(6, 6, 'audad', 'e44', 33, 33, 0, '2027-10-13');

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_penjualan`
--

CREATE TABLE `detail_penjualan` (
  `id_detail` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `id_batch` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_jual` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ;

--
-- Dumping data untuk tabel `detail_penjualan`
--

INSERT INTO `detail_penjualan` (`id_detail`, `id_transaksi`, `id_batch`, `jumlah`, `harga_jual`, `subtotal`) VALUES
(1, 1, 1, 7, 499999.00, 3499993.00),
(2, 1, 5, 1, 456789.00, 456789.00),
(3, 2, 1, 2, 499999.00, 999998.00),
(4, 3, 1, 3, 499999.00, 1499997.00),
(5, 3, 2, 3, 499999.00, 1499997.00),
(6, 4, 5, 21, 456789.00, 9592569.00),
(7, 4, 3, 79, 456789.00, 36086331.00),
(8, 5, 2, 1, 499999.00, 499999.00),
(9, 6, 3, 11, 456789.00, 5024679.00),
(10, 6, 2, 1, 499999.00, 499999.00),
(11, 7, 2, 4, 499999.00, 1999996.00),
(12, 7, 4, 1, 456789.00, 456789.00),
(13, 8, 2, 16, 499999.00, 7999984.00),
(14, 8, 4, 2, 456789.00, 913578.00),
(15, 9, 2, 4, 499999.00, 1999996.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori_obat`
--

CREATE TABLE `kategori_obat` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori_obat`
--

INSERT INTO `kategori_obat` (`id_kategori`, `nama_kategori`, `deskripsi`) VALUES
(1, 'Analgesik dan Antipiretik', 'Obat pereda nyeri dan penurun demam'),
(2, 'Antibiotik', 'Kategori obat antibiotik'),
(3, 'Vitamin dan Suplemen', 'Vitamin dan suplemen'),
(4, 'Obat Batuk dan Flu', 'Obat untuk gejala batuk dan flu'),
(5, 'Antasida dan Lambung', 'Obat untuk gangguan lambung'),
(6, 'Antihistamin', 'Obat untuk gejala alergi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `obat`
--

CREATE TABLE `obat` (
  `kode_obat` varchar(20) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `nama_obat` varchar(150) NOT NULL,
  `satuan` varchar(30) NOT NULL,
  `harga_jual` decimal(12,2) NOT NULL,
  `stok_minimum` int(11) NOT NULL DEFAULT 0,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ;

--
-- Dumping data untuk tabel `obat`
--

INSERT INTO `obat` (`kode_obat`, `id_kategori`, `nama_obat`, `satuan`, `harga_jual`, `stok_minimum`, `status`) VALUES
('audad', 1, 'racun tikus', 'botol', 456789.00, 23, 'aktif'),
('JKK12', 4, 'adalah', 'tablet', 499999.00, 31, 'aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `metode_pembayaran` enum('tunai','qris') NOT NULL,
  `jumlah_bayar` decimal(12,2) NOT NULL,
  `jumlah_kembalian` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status_pembayaran` enum('berhasil','belum_dikonfirmasi','dibatalkan') NOT NULL
) ;

--
-- Dumping data untuk tabel `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `id_transaksi`, `metode_pembayaran`, `jumlah_bayar`, `jumlah_kembalian`, `status_pembayaran`) VALUES
(1, 1, 'qris', 3956782.00, 0.00, 'berhasil'),
(2, 2, 'qris', 999998.00, 0.00, 'berhasil'),
(3, 3, 'qris', 2999994.00, 0.00, 'berhasil'),
(4, 4, 'qris', 45678900.00, 0.00, 'berhasil'),
(5, 7, 'tunai', 3000000.00, 543215.00, 'berhasil');

-- --------------------------------------------------------

--
-- Struktur dari tabel `stok_masuk`
--

CREATE TABLE `stok_masuk` (
  `id_stok_masuk` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `tanggal_masuk` datetime NOT NULL DEFAULT current_timestamp(),
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `stok_masuk`
--

INSERT INTO `stok_masuk` (`id_stok_masuk`, `id_user`, `tanggal_masuk`, `keterangan`) VALUES
(1, 1, '2026-11-27 22:47:05', 'berbahaya'),
(2, 1, '2026-11-27 22:47:43', 'we'),
(3, 1, '2026-11-27 22:53:05', 'ww'),
(4, 1, '2026-11-27 22:54:20', 'qw'),
(5, 1, '2026-11-27 22:55:07', '22'),
(6, 1, '2026-11-27 22:55:48', '23');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `tanggal_transaksi` datetime NOT NULL DEFAULT current_timestamp(),
  `total_transaksi` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status_transaksi` enum('menunggu','selesai','dibatalkan') NOT NULL DEFAULT 'menunggu',
  `batas_waktu` datetime DEFAULT NULL
) ;

--
-- Dumping data untuk tabel `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `id_user`, `tanggal_transaksi`, `total_transaksi`, `status_transaksi`, `batas_waktu`) VALUES
(1, 2, '2026-11-27 23:15:42', 3956782.00, 'selesai', '2026-11-27 23:30:42'),
(2, 2, '2026-11-27 23:38:08', 999998.00, 'selesai', '2026-11-27 23:53:08'),
(3, 2, '2026-11-27 23:38:46', 2999994.00, 'selesai', '2026-11-27 23:53:46'),
(4, 2, '2026-11-27 23:55:32', 45678900.00, 'selesai', '2026-11-28 00:10:32'),
(5, 2, '2026-11-28 00:14:55', 499999.00, 'dibatalkan', '2026-11-28 00:29:55'),
(6, 2, '2026-11-28 00:16:09', 5524678.00, 'dibatalkan', '2026-11-28 00:31:09'),
(7, 2, '2026-11-30 20:46:23', 2456785.00, 'selesai', '2026-11-30 21:01:23'),
(8, 2, '2026-11-30 21:07:20', 8913562.00, 'dibatalkan', '2026-11-30 21:22:20'),
(9, 2, '2026-12-05 17:27:21', 1999996.00, 'dibatalkan', '2026-12-05 17:42:21');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','kasir') NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id_user`, `nama`, `username`, `password`, `role`, `status`) VALUES
(1, 'Administrator', 'admin', '$2y$10$/HDL7RIG3xokTO/JL6Igq.JQbG6b1ziFSmZh12nDOHJbv.FQ9JdQG', 'admin', 'aktif'),
(2, 'waiz', 'kasir1', '$2y$10$b3mYKCPKKq2w.O3dm19y1OzLw/.uuRzkY7fr5n.mSs5FQW20rPyia', 'kasir', 'aktif');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `batch_stok`
--
ALTER TABLE `batch_stok`
  ADD PRIMARY KEY (`id_batch`),
  ADD KEY `fk_batch_stok_masuk` (`id_stok_masuk`),
  ADD KEY `fk_batch_obat` (`kode_obat`);

--
-- Indeks untuk tabel `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD PRIMARY KEY (`id_detail`),
  ADD UNIQUE KEY `uq_detail_transaksi_batch` (`id_transaksi`,`id_batch`),
  ADD KEY `fk_detail_batch` (`id_batch`);

--
-- Indeks untuk tabel `kategori_obat`
--
ALTER TABLE `kategori_obat`
  ADD PRIMARY KEY (`id_kategori`),
  ADD UNIQUE KEY `nama_kategori` (`nama_kategori`);

--
-- Indeks untuk tabel `obat`
--
ALTER TABLE `obat`
  ADD PRIMARY KEY (`kode_obat`),
  ADD KEY `fk_obat_kategori` (`id_kategori`);

--
-- Indeks untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD UNIQUE KEY `id_transaksi` (`id_transaksi`);

--
-- Indeks untuk tabel `stok_masuk`
--
ALTER TABLE `stok_masuk`
  ADD PRIMARY KEY (`id_stok_masuk`),
  ADD KEY `fk_stok_masuk_user` (`id_user`);

--
-- Indeks untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `fk_transaksi_user` (`id_user`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `batch_stok`
--
ALTER TABLE `batch_stok`
  MODIFY `id_batch` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kategori_obat`
--
ALTER TABLE `kategori_obat`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `stok_masuk`
--
ALTER TABLE `stok_masuk`
  MODIFY `id_stok_masuk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `batch_stok`
--
ALTER TABLE `batch_stok`
  ADD CONSTRAINT `fk_batch_obat` FOREIGN KEY (`kode_obat`) REFERENCES `obat` (`kode_obat`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_batch_stok_masuk` FOREIGN KEY (`id_stok_masuk`) REFERENCES `stok_masuk` (`id_stok_masuk`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD CONSTRAINT `fk_detail_batch` FOREIGN KEY (`id_batch`) REFERENCES `batch_stok` (`id_batch`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_transaksi` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `obat`
--
ALTER TABLE `obat`
  ADD CONSTRAINT `fk_obat_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_obat` (`id_kategori`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `fk_pembayaran_transaksi` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `stok_masuk`
--
ALTER TABLE `stok_masuk`
  ADD CONSTRAINT `fk_stok_masuk_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `fk_transaksi_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
