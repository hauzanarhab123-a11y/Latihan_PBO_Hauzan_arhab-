<?php
// Tiket.php

abstract class Tiket {
    // Properti Terenkapsulasi (protected) sesuai kriteria soal
    protected $id_tiket;
    protected $nama_film;
    protected $jadwal_tayang;
    protected $jumlah_kursi;
    protected $harga_dasar_tiket;

    // Constructor untuk memetakan data dari database nanti
    public function __construct($id_tiket, $nama_film, $jadwal_tayang, $jumlah_kursi, $harga_dasar_tiket) {
        $this->id_tiket          = $id_tiket;
        $this->nama_film         = $nama_film;
        $this->jadwal_tayang     = $jadwal_tayang;
        $this->jumlah_kursi      = $jumlah_kursi;
        $this->harga_dasar_tiket = $harga_dasar_tiket;
    }

    // Metode Abstrak wajib tanpa body
    abstract public function hitungTotalHarga();
    abstract public function tampilkanInfoFasilitas();
}
?>