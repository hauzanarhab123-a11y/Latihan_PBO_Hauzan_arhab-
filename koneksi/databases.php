<?php
// koneksi/database.php

$host     = "localhost";
$username = "root";
$password = ""; 
$database = "db_latihan_pbo_trpl1b_hauzan_arhab"; // Nama database kamu sesuai Tahap 1

$koneksi = mysqli_connect($host, $username, $password, $database);

if (!$koneksi) {
    die("Koneksi database gagal: " . mysqli_connect_error());
}
?>