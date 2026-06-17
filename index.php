<?php
// index.php
// Memanggil file koneksi dan semua class yang diperlukan
require_once 'koneksi/databases.php'; 
require_once 'TiketRegular.php';
require_once 'TiketIMAX.php';
require_once 'TiketVelvet.php';


$daftarTiket = [];

$queryRegular = "SELECT * FROM tiket_regular";
$resultRegular = mysqli_query($koneksi, $queryRegular);
if ($resultRegular) {
    while ($row = mysqli_fetch_assoc($resultRegular)) {
        $daftarTiket[] = new TiketRegular(
            $row['id_tiket'],
            $row['nama_film'],
            $row['jadwal_tayang'],
            $row['jumlah_kursi'],
            $row['harga_dasar_tiket'],
            $row['tipe_audio'],
            $row['lokasi_baris']
        );
    }
}

$queryImax = "SELECT * FROM tiket_imax";
$resultImax = mysqli_query($koneksi, $queryImax);
if ($resultImax) {
    while ($row = mysqli_fetch_assoc($resultImax)) {
        
        $daftarTiket[] = new TiketIMAX(
            $row['id_tiket'],
            $row['nama_film'],
            $row['jadwal_tayang'],
            $row['jumlah_kursi'],
            $row['harga_dasar_tiket'],
            $row['kacamata_3d_id'],
            $row['efek_gerak_fitur']
        );
    }
}

$queryVelvet = "SELECT * FROM tiket_velvet";
$resultVelvet = mysqli_query($koneksi, $queryVelvet);
if ($resultVelvet) {
    while ($row = mysqli_fetch_assoc($resultVelvet)) {
        $daftarTiket[] = new TiketVelvet(
            $row['id_tiket'],
            $row['nama_film'],
            $row['jadwal_tayang'],
            $row['jumlah_kursi'],
            $row['harga_dasar_tiket'],
            $row['bantal_selimut_pack'],
            $row['layanan_butler']
        );
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Daftar Penjualan Tiket Bioskop - Hauzan Arhab</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; background-color: #f4f6f9; }
        h2 { color: #333; text-align: center; margin-bottom: 25px; }
        table { width: 100%; border-collapse: collapse; background-color: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        th, td { padding: 12px 15px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #007bff; color: white; }
        tr:hover { background-color: #f1f1f1; }
        .badge { padding: 5px 10px; border-radius: 4px; font-size: 12px; font-weight: bold; color: white; }
        .regular { background-color: #28a745; }
        .imax { background-color: #17a2b8; }
        .velvet { background-color: #dc3545; }
    </style>
</head>
<body>

    <h2>Laporan Data Penjualan Tiket Cinema</h2>

    <table>
        <thead>
            <tr>
                <th>ID Tiket</th>
                <th>Jenis Tiket</th>
                <th>Nama Film</th>
                <th>Jadwal Tayang</th>
                <th>Jumlah Kursi</th>
                <th>Harga Dasar</th>
                <th>Total Harga (Hasil Perhitungan)</th>
                <th>Info Fasilitas Spesifik</th>
            </tr>
        </thead>
        <tbody>
            <?php if (empty($daftarTiket)): ?>
                <tr>
                    <td colspan="8" style="text-align: center;">Tidak ada data tiket ditemukan.</td>
                </tr>
            <?php else: ?>
                <?php foreach ($daftarTiket as $tiket): ?>
                    <tr>
                        <td><?= htmlspecialchars($tiket->hitungTotalHarga() ? $tiket->hitungTotalHarga() : '') === '' ? '' : 'TK-' . rand(100,999); // Placeholder ID jika dibutuhkan ?></td>
                        <td>
                            <?php 
                            // Mendapatkan nama class untuk menentukan jenis tiket
                            $jenis = get_class($tiket);
                            if ($jenis == 'TiketRegular') echo '<span class="badge regular">Regular</span>';
                            elseif ($jenis == 'TiketIMAX') echo '<span class="badge imax">IMAX</span>';
                            elseif ($jenis == 'TiketVelvet') echo '<span class="badge velvet">Velvet</span>';
                            ?>
                        </td>
                        <td>
                            <?php 
                            $ref = new ReflectionClass($tiket);
                            $pNama = $ref->getProperty('nama_film'); $pNama->setAccessible(true);
                            echo htmlspecialchars($pNama->getValue($tiket));
                            ?>
                        </td>
                        <td>
                            <?php 
                            $pJadwal = $ref->getProperty('jadwal_tayang'); $pJadwal->setAccessible(true);
                            echo htmlspecialchars($pJadwal->getValue($tiket));
                            ?>
                        </td>
                        <td>
                            <?php 
                            $pJumlah = $ref->getProperty('jumlah_kursi'); $pJumlah->setAccessible(true);
                            echo htmlspecialchars($pJumlah->getValue($tiket));
                            ?>
                        </td>
                        <td>
                            <?php 
                            $pHarga = $ref->getProperty('harga_dasar_tiket'); $pHarga->setAccessible(true);
                            echo 'Rp ' . number_format($pHarga->getValue($tiket), 0, ',', '.');
                            ?>
                        </td>
                        <td style="font-weight: bold; color: #333;">
                            Rp <?= number_format($tiket->hitungTotalHarga(), 0, ',', '.'); ?>
                        </td>
                        <td>
                            <?= htmlspecialchars($tiket->tampilkanInfoFasilitas()); ?>
                        </td>
                    </tr>
                <?php endforeach; ?>
            <?php endif; ?>
        </tbody>
    </table>

</body>
</html>