<?php

class Database {
    // Properti untuk menyimpan kredensial database
    private $host = "localhost";
    private $username = "root";
    private $password = "";
    private $database = "db_rumahsakit";
    public $conn;

    // Constructor: otomatis berjalan saat objek dibuat
    public function __construct() {
        // Membuat koneksi menggunakan mysqli dengan pendekatan OOP
        $this->conn = new mysqli($this->host, $this->username, $this->password, $this->database);

        // Memeriksa apakah koneksi gagal
        if ($this->conn->connect_error) {
            die("Koneksi ke database gagal: " . $this->conn->connect_error);
        }

        // Pesan jika koneksi berhasil
        echo "Koneksi berhasil! Anda telah terhubung ke database '" . $this->database . "'.<br>";
    }
}

// Menginisialisasi objek dari class Database untuk menguji koneksi
$db = new Database();

?>